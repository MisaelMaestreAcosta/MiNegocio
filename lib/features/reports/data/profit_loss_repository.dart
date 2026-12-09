import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/utils/stream_combinators.dart';
import 'package:mi_negocio/features/reports/domain/profit_loss_calculator.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';

/// Reads period sales, closures, expenses, inventory movements and money ledger into [ProfitLossReport]s.
class ProfitLossRepository {
  ProfitLossRepository(this._db);

  final AppDatabase _db;

  /// Streams live P&L, cash flow separation and commercial rankings for [range].
  Stream<ProfitLossReport> watchReport(ReportDateRange range) {
    final closuresStream =
        (_db.select(_db.dailyClosures)..where(
              (t) =>
                  t.isCurrent.equals(true) &
                  t.businessDate.isBiggerOrEqualValue(range.startDate) &
                  t.businessDate.isSmallerOrEqualValue(range.endDate),
            ))
            .watch();

    final salesStream =
        (_db.select(_db.sales)..where(
              (t) =>
                  t.saleDate.isBiggerOrEqualValue(range.startDate) &
                  t.saleDate.isSmallerOrEqualValue(range.endDate),
            ))
            .watch();

    final saleItemsStream = _db.select(_db.saleItems).watch();
    final returnItemsStream = _db.select(_db.saleReturnItems).watch();

    final salesBundle = combineLatest4<
      List<DailyClosure>,
      List<Sale>,
      List<SaleItem>,
      List<SaleReturnItem>,
      ({
        List<DailyClosure> closures,
        List<Sale> sales,
        List<SaleItem> saleItems,
        List<SaleReturnItem> returnItems,
      })
    >(
      closuresStream,
      salesStream,
      saleItemsStream,
      returnItemsStream,
      (closures, sales, saleItems, returnItems) => (
        closures: closures,
        sales: sales,
        saleItems: saleItems,
        returnItems: returnItems,
      ),
    );

    final expensesStream =
        (_db.select(_db.expenses)..where(
              (t) =>
                  t.expenseDate.isBiggerOrEqualValue(range.startDate) &
                  t.expenseDate.isSmallerOrEqualValue(range.endDate),
            ))
            .watch();

    final expenseCategoriesStream = _db.select(_db.expenseCategories).watch();

    final inventoryMovementsStream =
        (_db.select(_db.inventoryMovements)..where(
              (t) =>
                  t.movementDate.isBiggerOrEqualValue(range.startDate) &
                  t.movementDate.isSmallerOrEqualValue(range.endDate),
            ))
            .watch();

    final activeProductsStream = (_db.select(
      _db.products,
    )..where((t) => t.isActive.equals(true))).watch();

    final operationsBundle = combineLatest4<
      List<Expense>,
      List<ExpenseCategory>,
      List<InventoryMovement>,
      List<Product>,
      ({
        List<Expense> expenses,
        List<ExpenseCategory> categories,
        List<InventoryMovement> movements,
        List<Product> products,
      })
    >(
      expensesStream,
      expenseCategoriesStream,
      inventoryMovementsStream,
      activeProductsStream,
      (expenses, categories, movements, products) => (
        expenses: expenses,
        categories: categories,
        movements: movements,
        products: products,
      ),
    );

    final moneyMovementsStream =
        (_db.select(_db.moneyMovements)..where(
              (t) =>
                  t.movementDate.isBiggerOrEqualValue(range.startDate) &
                  t.movementDate.isSmallerOrEqualValue(range.endDate),
            ))
            .watch();

    return combineLatest3(
      salesBundle,
      operationsBundle,
      moneyMovementsStream,
      (salesData, opsData, moneyMovements) {
        return ProfitLossCalculator.compute(
          range: range,
          currentClosures: salesData.closures,
          sales: salesData.sales,
          saleItems: salesData.saleItems,
          returnItems: salesData.returnItems,
          expenses: opsData.expenses,
          expenseCategories: opsData.categories,
          inventoryMovements: opsData.movements,
          activeProducts: opsData.products,
          moneyMovements: moneyMovements,
        );
      },
    );
  }

  /// Loads a single snapshot of the P&L report for [range] (useful for batch export).
  Future<ProfitLossReport> loadReport(ReportDateRange range) {
    return watchReport(range).first;
  }
}
