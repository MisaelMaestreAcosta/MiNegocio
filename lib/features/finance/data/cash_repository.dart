import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:uuid/uuid.dart';

/// Persists and reconciles cash drawer and personal Nequi ledger movements (RN06 / CA07 / CA08).
class CashRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  CashRepository(this._db);

  /// Streams cash drawer inflows, outflows and expected balance for [businessDate].
  Stream<CashDrawerSummary> watchCashDrawerSummary(String businessDate) {
    return (_db.select(_db.moneyMovements)
          ..where(
            (t) =>
                t.movementDate.equals(businessDate) &
                t.account.equals(MoneyAccount.cashDrawer.dbValue),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.movementTimestamp),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch()
        .map((rows) {
          var openingFloat = 0;
          var salesCashIn = 0;
          var otherCashIn = 0;
          var cashOut = 0;

          for (final mov in rows) {
            if (mov.direction == MoneyDirection.inflow.dbValue) {
              if (mov.category == MoneyMovementCategory.openingFloat.dbValue) {
                openingFloat += mov.amountCop4;
              } else if (mov.category ==
                  MoneyMovementCategory.salePayment.dbValue) {
                salesCashIn += mov.amountCop4;
              } else {
                otherCashIn += mov.amountCop4;
              }
            } else {
              cashOut += mov.amountCop4;
            }
          }

          final expectedCash =
              openingFloat + salesCashIn + otherCashIn - cashOut;

          return CashDrawerSummary(
            date: businessDate,
            expectedCashCop4: expectedCash,
            openingFloatCop4: openingFloat,
            salesCashInCop4: salesCashIn,
            otherCashInCop4: otherCashIn,
            cashOutCop4: cashOut,
            movements: rows,
          );
        });
  }

  /// Streams Nequi movements separating commercial sales from personal/pending transfers (CA08).
  Stream<NequiLedgerSummary> watchNequiSummary(String businessDate) {
    return (_db.select(_db.moneyMovements)
          ..where(
            (t) =>
                t.movementDate.equals(businessDate) &
                t.account.equals(MoneyAccount.nequiPersonal.dbValue),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.movementTimestamp),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch()
        .map((rows) {
          var businessSalesIn = 0;
          var businessOutflows = 0;
          var ownerFundsNet = 0;
          var pendingCount = 0;
          var personalCount = 0;

          for (final mov in rows) {
            final category = MoneyMovementCategory.fromDb(mov.category);
            final isIn = mov.direction == MoneyDirection.inflow.dbValue;

            switch (category) {
              case MoneyMovementCategory.salePayment:
                businessSalesIn += mov.amountCop4;
              case MoneyMovementCategory.saleRefund:
                businessSalesIn -= mov.amountCop4;
              case MoneyMovementCategory.purchasePayment:
              case MoneyMovementCategory.businessExpense:
                businessOutflows += mov.amountCop4;
              case MoneyMovementCategory.ownerContribution:
              case MoneyMovementCategory.transferIn:
                ownerFundsNet += mov.amountCop4;
              case MoneyMovementCategory.ownerWithdrawal:
              case MoneyMovementCategory.transferOut:
                ownerFundsNet -= mov.amountCop4;
              case MoneyMovementCategory.pendingClassification:
                pendingCount++;
              case MoneyMovementCategory.personalNonBusiness:
                personalCount++;
              case MoneyMovementCategory.openingFloat:
                if (isIn) ownerFundsNet += mov.amountCop4;
            }
          }

          return NequiLedgerSummary(
            date: businessDate,
            businessSalesInCop4: businessSalesIn,
            businessOutflowsCop4: businessOutflows,
            ownerFundsNetCop4: ownerFundsNet,
            pendingClassificationCount: pendingCount,
            personalExcludedCount: personalCount,
            movements: rows,
          );
        });
  }

  /// Idempotently records a manual cash drawer or Nequi movement (float, contribution, withdrawal, personal).
  Future<String> recordMoneyMovement({
    required String operationKey,
    required String movementDate,
    required MoneyAccount account,
    required MoneyDirection direction,
    required MoneyMovementCategory category,
    required int amountCop4,
    String? notes,
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    if (amountCop4 <= 0) {
      throw ArgumentError.value(
        amountCop4,
        'amountCop4',
        'Movement amount must be greater than zero.',
      );
    }

    return _db.transaction(() async {
      final existing =
          await (_db.select(_db.moneyMovements)
                ..where((t) => t.operationKey.equals(operationKey)))
              .getSingleOrNull();
      if (existing != null) return existing.id;

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final id = _uuid.v7();

      await _db
          .into(_db.moneyMovements)
          .insert(
            MoneyMovementsCompanion.insert(
              id: id,
              operationKey: operationKey,
              movementDate: movementDate,
              movementTimestamp: now.toIso8601String(),
              account: account.dbValue,
              direction: direction.dbValue,
              category: category.dbValue,
              amountCop4: amountCop4,
              referenceType: const Value('MANUAL'),
              referenceId: Value(id),
              notes: Value(_emptyToNull(notes)),
              createdAt: nowIso,
            ),
          );
      return id;
    });
  }

  /// Atomically moves money between [fromAccount] and [toAccount] without affecting sales or profit (RN06).
  Future<String> recordTransfer({
    required String operationKey,
    required String movementDate,
    required MoneyAccount fromAccount,
    required MoneyAccount toAccount,
    required int amountCop4,
    String? notes,
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    if (fromAccount == toAccount) {
      throw ArgumentError(
        'La cuenta origen y destino deben ser distintas para un traslado.',
      );
    }
    if (amountCop4 <= 0) {
      throw ArgumentError.value(
        amountCop4,
        'amountCop4',
        'Transfer amount must be greater than zero.',
      );
    }

    return _db.transaction(() async {
      final outKey = '$operationKey-out';
      final existing = await (_db.select(
        _db.moneyMovements,
      )..where((t) => t.operationKey.equals(outKey))).getSingleOrNull();
      if (existing != null) {
        return existing.transferGroupId ?? existing.id;
      }

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final nowTs = now.toIso8601String();
      final groupId = _uuid.v7();
      final cleanNotes = _emptyToNull(notes) ?? 'Traslado entre cuentas';

      await _db
          .into(_db.moneyMovements)
          .insert(
            MoneyMovementsCompanion.insert(
              id: _uuid.v7(),
              operationKey: outKey,
              movementDate: movementDate,
              movementTimestamp: nowTs,
              account: fromAccount.dbValue,
              direction: MoneyDirection.outflow.dbValue,
              category: MoneyMovementCategory.transferOut.dbValue,
              amountCop4: amountCop4,
              referenceType: const Value('TRANSFER'),
              referenceId: Value(groupId),
              transferGroupId: Value(groupId),
              notes: Value(cleanNotes),
              createdAt: nowIso,
            ),
          );

      await _db
          .into(_db.moneyMovements)
          .insert(
            MoneyMovementsCompanion.insert(
              id: _uuid.v7(),
              operationKey: '$operationKey-in',
              movementDate: movementDate,
              movementTimestamp: nowTs,
              account: toAccount.dbValue,
              direction: MoneyDirection.inflow.dbValue,
              category: MoneyMovementCategory.transferIn.dbValue,
              amountCop4: amountCop4,
              referenceType: const Value('TRANSFER'),
              referenceId: Value(groupId),
              transferGroupId: Value(groupId),
              notes: Value(cleanNotes),
              createdAt: nowIso,
            ),
          );

      return groupId;
    });
  }

  /// Marks a commercial Nequi movement as reconciled without duplicating its linked sale (CA08).
  Future<void> reconcileMovement({
    required String movementId,
    bool isReconciled = true,
  }) async {
    await (_db.update(_db.moneyMovements)
          ..where((t) => t.id.equals(movementId)))
        .write(MoneyMovementsCompanion(isReconciled: Value(isReconciled)));
  }

  /// Reclassifies a pending Nequi movement once verified by the owner (CA08).
  Future<void> reclassifyPendingMovement({
    required String movementId,
    required MoneyMovementCategory newCategory,
    String? notes,
  }) async {
    await (_db.update(
      _db.moneyMovements,
    )..where((t) => t.id.equals(movementId))).write(
      MoneyMovementsCompanion(
        category: Value(newCategory.dbValue),
        notes: notes == null ? const Value.absent() : Value(_emptyToNull(notes)),
      ),
    );
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
