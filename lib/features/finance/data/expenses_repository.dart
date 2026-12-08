import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/utils/stream_combinators.dart';
import 'package:mi_negocio/features/finance/domain/expense_allocation_calculator.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:uuid/uuid.dart';

/// Persists expense categories and business/shared expenses idempotently (RN05 / CA07).
class ExpensesRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  ExpensesRepository(this._db);

  /// Streams active expense categories ordered alphabetically.
  Stream<List<ExpenseCategory>> watchActiveCategories() {
    return (_db.select(_db.expenseCategories)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  /// Creates or updates an expense category with optional shared default split.
  Future<String> saveCategory({
    String? existingId,
    required String name,
    bool isSharedByDefault = false,
    int? defaultBusinessShareBps,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Category name cannot be empty.');
    }
    if (defaultBusinessShareBps != null &&
        (defaultBusinessShareBps < 0 || defaultBusinessShareBps > 10000)) {
      throw RangeError.range(
        defaultBusinessShareBps,
        0,
        10000,
        'defaultBusinessShareBps',
        'Default share must be between 0% and 100%.',
      );
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    return _db.transaction(() async {
      final all = await _db.select(_db.expenseCategories).get();
      for (final other in all) {
        if (other.id != existingId &&
            other.isActive &&
            other.name.trim().toLowerCase() == trimmed.toLowerCase()) {
          throw StateError('Ya existe una categoría de gasto con ese nombre.');
        }
      }

      if (existingId == null) {
        final id = _uuid.v7();
        await _db
            .into(_db.expenseCategories)
            .insert(
              ExpenseCategoriesCompanion.insert(
                id: id,
                name: trimmed,
                isSharedByDefault: Value(isSharedByDefault),
                defaultBusinessShareBps: Value(defaultBusinessShareBps),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
        return id;
      } else {
        await (_db.update(
          _db.expenseCategories,
        )..where((t) => t.id.equals(existingId))).write(
          ExpenseCategoriesCompanion(
            name: Value(trimmed),
            isSharedByDefault: Value(isSharedByDefault),
            defaultBusinessShareBps: Value(defaultBusinessShareBps),
            updatedAt: Value(nowIso),
          ),
        );
        return existingId;
      }
    });
  }

  /// Soft-deletes an expense category while preserving historical expenses.
  Future<void> deactivateCategory(String categoryId) async {
    await (_db.update(
      _db.expenseCategories,
    )..where((t) => t.id.equals(categoryId))).write(
      ExpenseCategoriesCompanion(
        isActive: const Value(false),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Streams expenses for a specific [yearMonth] (`YYYY-MM`), newest first.
  Stream<List<ExpenseSummary>> watchExpensesForMonth(String yearMonth) {
    final expensesStream =
        (_db.select(_db.expenses)
              ..where((t) => t.expenseDate.like('$yearMonth-%'))
              ..orderBy([
                (t) => OrderingTerm.desc(t.expenseDate),
                (t) => OrderingTerm.desc(t.createdAt),
              ]))
            .watch();

    return _combineWithCategories(expensesStream);
  }

  /// Streams expenses within [fromDate]..[toDate] (`YYYY-MM-DD`), newest first.
  Stream<List<ExpenseSummary>> watchExpensesForDateRange(
    String fromDate,
    String toDate,
  ) {
    final expensesStream =
        (_db.select(_db.expenses)
              ..where(
                (t) =>
                    t.expenseDate.isBiggerOrEqualValue(fromDate) &
                    t.expenseDate.isSmallerOrEqualValue(toDate),
              )
              ..orderBy([
                (t) => OrderingTerm.desc(t.expenseDate),
                (t) => OrderingTerm.desc(t.createdAt),
              ]))
            .watch();

    return _combineWithCategories(expensesStream);
  }

  Stream<List<ExpenseSummary>> _combineWithCategories(
    Stream<List<Expense>> expensesStream,
  ) {
    final categoriesStream = _db.select(_db.expenseCategories).watch();
    return combineLatest2<
      List<Expense>,
      List<ExpenseCategory>,
      List<ExpenseSummary>
    >(expensesStream, categoriesStream, (expenses, categories) {
      final catById = {for (final c in categories) c.id: c};
      return expenses.map((e) {
        final cat = catById[e.categoryId];
        return ExpenseSummary(
          expense: e,
          categoryName: cat?.name ?? 'General',
          isSharedCategory: cat?.isSharedByDefault ?? false,
        );
      }).toList();
    });
  }

  /// Atomically and idempotently records a business or shared expense (RN05 / CA07).
  Future<String> recordExpense({
    required String operationKey,
    required String categoryId,
    required String expenseDate,
    String? periodLabel,
    required String description,
    required int totalBillCop4,
    int? businessShareBps,
    bool absorbedInProductCost = false,
    String? allocationBasis,
    required ExpensePaymentSource paidFrom,
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    final cleanDesc = description.trim();
    if (cleanDesc.isEmpty) {
      throw ArgumentError.value(
        description,
        'description',
        'Expense description cannot be empty.',
      );
    }

    return _db.transaction(() async {
      final existing =
          await (_db.select(_db.expenses)
                ..where((t) => t.operationKey.equals(operationKey)))
              .getSingleOrNull();
      if (existing != null) {
        return existing.id;
      }

      final businessAmountCop4 = absorbedInProductCost
          ? 0
          : ExpenseAllocationCalculator.computeBusinessShareCop4(
              totalBillCop4: totalBillCop4,
              businessShareBps: businessShareBps,
            );
      final allocationStatus =
          ExpenseAllocationCalculator.resolveAllocationStatus(
            businessShareBps: businessShareBps,
            absorbedInProductCost: absorbedInProductCost,
          );

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final nowTimestamp = now.toIso8601String();
      final expenseId = _uuid.v7();

      await _db
          .into(_db.expenses)
          .insert(
            ExpensesCompanion.insert(
              id: expenseId,
              operationKey: operationKey,
              categoryId: categoryId,
              expenseDate: expenseDate,
              periodLabel: Value(_emptyToNull(periodLabel)),
              description: cleanDesc,
              totalBillCop4: totalBillCop4,
              businessShareBps: Value(businessShareBps),
              businessAmountCop4: Value(businessAmountCop4),
              allocationStatus: allocationStatus.dbValue,
              allocationBasis: Value(_emptyToNull(allocationBasis)),
              paidFrom: paidFrom.dbValue,
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      // Only business cash drawer or business Nequi payments deduct from store accounts (CA07).
      if (paidFrom == ExpensePaymentSource.cashDrawer ||
          paidFrom == ExpensePaymentSource.nequiBusiness) {
        final outflowCop4 = businessAmountCop4 ?? totalBillCop4;
        if (outflowCop4 > 0) {
          final account = paidFrom == ExpensePaymentSource.cashDrawer
              ? MoneyAccount.cashDrawer.dbValue
              : MoneyAccount.nequiPersonal.dbValue;
          await _db
              .into(_db.moneyMovements)
              .insert(
                MoneyMovementsCompanion.insert(
                  id: _uuid.v7(),
                  operationKey: '$operationKey-outflow',
                  movementDate: expenseDate,
                  movementTimestamp: nowTimestamp,
                  account: account,
                  direction: MoneyDirection.outflow.dbValue,
                  category: MoneyMovementCategory.businessExpense.dbValue,
                  amountCop4: outflowCop4,
                  referenceType: const Value('EXPENSE'),
                  referenceId: Value(expenseId),
                  notes: Value(cleanDesc),
                  createdAt: nowIso,
                ),
              );
        }
      }

      return expenseId;
    });
  }

  /// Resolves or updates the business percentage allocation on an existing expense.
  Future<void> updateExpenseAllocation({
    required String expenseId,
    required int? businessShareBps,
    required bool absorbedInProductCost,
    String? allocationBasis,
  }) async {
    await _db.transaction(() async {
      final expense = await (_db.select(
        _db.expenses,
      )..where((t) => t.id.equals(expenseId))).getSingle();

      final businessAmountCop4 = absorbedInProductCost
          ? 0
          : ExpenseAllocationCalculator.computeBusinessShareCop4(
              totalBillCop4: expense.totalBillCop4,
              businessShareBps: businessShareBps,
            );
      final allocationStatus =
          ExpenseAllocationCalculator.resolveAllocationStatus(
            businessShareBps: businessShareBps,
            absorbedInProductCost: absorbedInProductCost,
          );

      await (_db.update(
        _db.expenses,
      )..where((t) => t.id.equals(expenseId))).write(
        ExpensesCompanion(
          businessShareBps: Value(businessShareBps),
          businessAmountCop4: Value(businessAmountCop4),
          allocationStatus: Value(allocationStatus.dbValue),
          allocationBasis: Value(_emptyToNull(allocationBasis)),
          updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
        ),
      );
    });
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
