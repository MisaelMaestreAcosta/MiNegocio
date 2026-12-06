import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/utils/stream_combinators.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_calculator.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:uuid/uuid.dart';

/// Persists versioned daily closures and computes live day reconciliations (RN02 / CA02 / CA03 / CA12).
class DailyClosureRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  DailyClosureRepository(this._db);

  /// Streams the live reconciliation snapshot for [businessDate] (YYYY-MM-DD).
  Stream<DailyClosureReconciliation> watchDailyReconciliation(
    String businessDate,
  ) {
    final closuresStream =
        (_db.select(_db.dailyClosures)
              ..where((t) => t.businessDate.equals(businessDate))
              ..orderBy([(t) => OrderingTerm.desc(t.versionNumber)]))
            .watch();

    final salesStream = (_db.select(
      _db.sales,
    )..where((t) => t.saleDate.equals(businessDate))).watch();

    final saleItemsStream = _db.select(_db.saleItems).watch();
    final returnItemsStream = _db.select(_db.saleReturnItems).watch();
    final cashMovementsStream =
        (_db.select(_db.moneyMovements)..where(
              (t) =>
                  t.movementDate.equals(businessDate) &
                  t.account.equals('CASH_DRAWER'),
            ))
            .watch();

    final salesBundle = combineLatest4<
      List<Sale>,
      List<SaleItem>,
      List<SaleReturnItem>,
      List<MoneyMovement>,
      ({
        List<Sale> sales,
        List<SaleItem> saleItems,
        List<SaleReturnItem> returnItems,
        List<MoneyMovement> cashMovements,
      })
    >(
      salesStream,
      saleItemsStream,
      returnItemsStream,
      cashMovementsStream,
      (sales, saleItems, returnItems, cashMovements) => (
        sales: sales,
        saleItems: saleItems,
        returnItems: returnItems,
        cashMovements: cashMovements,
      ),
    );

    return combineLatest2<
      List<DailyClosure>,
      ({
        List<Sale> sales,
        List<SaleItem> saleItems,
        List<SaleReturnItem> returnItems,
        List<MoneyMovement> cashMovements,
      }),
      DailyClosureReconciliation
    >(closuresStream, salesBundle, (closures, bundle) {
      final currentClosure = closures.where((c) => c.isCurrent).firstOrNull;
      final metrics = _computeDayMetrics(
        sales: bundle.sales,
        saleItems: bundle.saleItems,
        returnItems: bundle.returnItems,
        cashMovements: bundle.cashMovements,
      );

      final scope = currentClosure == null
          ? null
          : DeclarationScope.fromDb(currentClosure.declarationScope);

      return DailyClosureCalculator.reconcile(
        businessDate: businessDate,
        declarationScope: scope,
        declaredSalesCop4: currentClosure?.declaredSalesCop4 ?? 0,
        includedItemizedSalesCop4: metrics.includedItemizedSalesCop4,
        additionalItemizedSalesCop4: metrics.additionalItemizedSalesCop4,
        knownCostRevenueCop4: metrics.knownCostRevenueCop4,
        knownCostOfSalesCop4: metrics.knownCostOfSalesCop4,
        hasMissingItemCosts: metrics.hasMissingItemCosts,
        expectedCashCop4: metrics.expectedCashCop4,
        countedCashCop4: currentClosure?.countedCashCop4,
        confirmedNequiSalesCop4: currentClosure?.confirmedNequiSalesCop4,
        currentClosure: currentClosure,
        versionHistory: closures,
      );
    });
  }

  /// Creates or versions a daily closure for [businessDate] without duplicating sales.
  Future<DailyClosureReconciliation> saveDailyClosure({
    required String businessDate,
    required DeclarationScope scope,
    int declaredSalesCop4 = 0,
    int? countedCashCop4,
    int? confirmedNequiSalesCop4,
    String? reopenReason,
    String? notes,
  }) async {
    if (declaredSalesCop4 < 0) {
      throw ArgumentError.value(
        declaredSalesCop4,
        'declaredSalesCop4',
        'Declared sales cannot be negative.',
      );
    }
    if (countedCashCop4 != null && countedCashCop4 < 0) {
      throw ArgumentError.value(
        countedCashCop4,
        'countedCashCop4',
        'Counted cash cannot be negative.',
      );
    }
    if (confirmedNequiSalesCop4 != null && confirmedNequiSalesCop4 < 0) {
      throw ArgumentError.value(
        confirmedNequiSalesCop4,
        'confirmedNequiSalesCop4',
        'Confirmed Nequi sales cannot be negative.',
      );
    }

    return _db.transaction(() async {
      final existingAll =
          await (_db.select(_db.dailyClosures)
                ..where((t) => t.businessDate.equals(businessDate))
                ..orderBy([(t) => OrderingTerm.desc(t.versionNumber)]))
              .get();

      final existingCurrent = existingAll.where((c) => c.isCurrent).firstOrNull;
      var nextVersion = 1;
      String? previousId;
      String? cleanReopenReason;

      if (existingCurrent != null) {
        cleanReopenReason = reopenReason?.trim();
        if (cleanReopenReason == null || cleanReopenReason.isEmpty) {
          throw ArgumentError.value(
            reopenReason,
            'reopenReason',
            'Se requiere un motivo para reabrir o corregir un cierre existente.',
          );
        }
        nextVersion = existingCurrent.versionNumber + 1;
        previousId = existingCurrent.id;
      }

      final daySales = await (_db.select(
        _db.sales,
      )..where((t) => t.saleDate.equals(businessDate))).get();
      final saleIds = daySales.map((s) => s.id).toSet();
      final dayItems = saleIds.isEmpty
          ? const <SaleItem>[]
          : await (_db.select(
              _db.saleItems,
            )..where((t) => t.saleId.isIn(saleIds))).get();
      final itemIds = dayItems.map((i) => i.id).toSet();
      final dayReturnItems = itemIds.isEmpty
          ? const <SaleReturnItem>[]
          : await (_db.select(
              _db.saleReturnItems,
            )..where((t) => t.originalSaleItemId.isIn(itemIds))).get();
      final dayCashMovements =
          await (_db.select(_db.moneyMovements)..where(
                (t) =>
                    t.movementDate.equals(businessDate) &
                    t.account.equals('CASH_DRAWER'),
              ))
              .get();

      final metrics = _computeDayMetrics(
        sales: daySales,
        saleItems: dayItems,
        returnItems: dayReturnItems,
        cashMovements: dayCashMovements,
      );

      final effectiveDeclaredCop4 = switch (scope) {
        DeclarationScope.detailedOnly || DeclarationScope.zeroConfirmed => 0,
        _ => declaredSalesCop4,
      };

      final totalItemized =
          metrics.includedItemizedSalesCop4 +
          metrics.additionalItemizedSalesCop4;
      if (scope == DeclarationScope.zeroConfirmed && totalItemized > 0) {
        throw StateError(
          'No puedes confirmar cero ventas porque ya existen ventas registradas en esta fecha.',
        );
      }

      final preview = DailyClosureCalculator.reconcile(
        businessDate: businessDate,
        declarationScope: scope,
        declaredSalesCop4: effectiveDeclaredCop4,
        includedItemizedSalesCop4: metrics.includedItemizedSalesCop4,
        additionalItemizedSalesCop4: metrics.additionalItemizedSalesCop4,
        knownCostRevenueCop4: metrics.knownCostRevenueCop4,
        knownCostOfSalesCop4: metrics.knownCostOfSalesCop4,
        hasMissingItemCosts: metrics.hasMissingItemCosts,
        expectedCashCop4: metrics.expectedCashCop4,
        countedCashCop4: countedCashCop4,
        confirmedNequiSalesCop4: confirmedNequiSalesCop4,
      );

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final closedAt = now.toIso8601String();

      if (existingCurrent != null) {
        await (_db.update(
          _db.dailyClosures,
        )..where((t) => t.id.equals(existingCurrent.id))).write(
          DailyClosuresCompanion(
            isCurrent: const Value(false),
            updatedAt: Value(nowIso),
          ),
        );
      }

      final newId = _uuid.v7();
      final inserted = await _db
          .into(_db.dailyClosures)
          .insertReturning(
            DailyClosuresCompanion.insert(
              id: newId,
              businessDate: businessDate,
              versionNumber: Value(nextVersion),
              isCurrent: const Value(true),
              previousClosureId: Value(previousId),
              reopenReason: Value(cleanReopenReason),
              closureStatus: preview.status.dbValue,
              declarationScope: scope.dbValue,
              declaredSalesCop4: Value(effectiveDeclaredCop4),
              itemizedSalesCop4: Value(preview.totalItemizedSalesCop4),
              unitemizedSalesCop4: Value(preview.unitemizedSalesCop4),
              countedCashCop4: Value(countedCashCop4),
              expectedCashCop4: Value(preview.expectedCashCop4),
              cashDifferenceCop4: Value(preview.cashDifferenceCop4),
              confirmedNequiSalesCop4: Value(confirmedNequiSalesCop4),
              notes: Value(_emptyToNull(notes)),
              closedAt: Value(closedAt),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      final updatedHistory = [inserted, ...existingAll];
      return DailyClosureCalculator.reconcile(
        businessDate: businessDate,
        declarationScope: scope,
        declaredSalesCop4: effectiveDeclaredCop4,
        includedItemizedSalesCop4: metrics.includedItemizedSalesCop4,
        additionalItemizedSalesCop4: metrics.additionalItemizedSalesCop4,
        knownCostRevenueCop4: metrics.knownCostRevenueCop4,
        knownCostOfSalesCop4: metrics.knownCostOfSalesCop4,
        hasMissingItemCosts: metrics.hasMissingItemCosts,
        expectedCashCop4: metrics.expectedCashCop4,
        countedCashCop4: countedCashCop4,
        confirmedNequiSalesCop4: confirmedNequiSalesCop4,
        currentClosure: inserted,
        versionHistory: updatedHistory,
      );
    });
  }

  static _DayMetrics _computeDayMetrics({
    required List<Sale> sales,
    required List<SaleItem> saleItems,
    required List<SaleReturnItem> returnItems,
    required List<MoneyMovement> cashMovements,
  }) {
    final itemsBySale = <String, List<SaleItem>>{};
    for (final item in saleItems) {
      itemsBySale.putIfAbsent(item.saleId, () => []).add(item);
    }

    final returnedQtyByItem = <String, int>{};
    final refundedAmtByItem = <String, int>{};
    for (final ri in returnItems) {
      returnedQtyByItem[ri.originalSaleItemId] =
          (returnedQtyByItem[ri.originalSaleItemId] ?? 0) +
          ri.quantityReturnedMilli;
      refundedAmtByItem[ri.originalSaleItemId] =
          (refundedAmtByItem[ri.originalSaleItemId] ?? 0) + ri.refundLineCop4;
    }

    var includedItemized = 0;
    var additionalItemized = 0;
    var knownCostRevenue = 0;
    var knownCostOfSales = 0;
    var hasMissingCosts = false;

    for (final sale in sales) {
      if (sale.status == SaleStatus.voided.dbValue) continue;
      if (sale.closureInclusion ==
          SaleClosureInclusion.additionalToDeclared.dbValue) {
        additionalItemized += sale.netTotalCop4;
      } else {
        includedItemized += sale.netTotalCop4;
      }

      for (final item in itemsBySale[sale.id] ?? const <SaleItem>[]) {
        final returnedQtyMilli = returnedQtyByItem[item.id] ?? 0;
        final refundedCop4 = refundedAmtByItem[item.id] ?? 0;
        final netQtyMilli = item.quantityMilli - returnedQtyMilli;
        final netRevenueCop4 = item.lineSubtotalCop4 - refundedCop4;
        if (netQtyMilli <= 0) continue;

        final unitCost = item.unitCostSnapshotCop4;
        if (unitCost == null ||
            item.costStatus == SaleItemCostStatus.pending.dbValue) {
          hasMissingCosts = true;
          continue;
        }

        knownCostRevenue += netRevenueCop4;
        final costNumerator =
            BigInt.from(netQtyMilli) * BigInt.from(unitCost) +
            BigInt.from(Quantity.scale ~/ 2);
        final lineCost = (costNumerator ~/ BigInt.from(Quantity.scale)).toInt();
        knownCostOfSales += lineCost;
      }
    }

    var expectedCash = 0;
    for (final mov in cashMovements) {
      expectedCash += mov.direction == 'IN' ? mov.amountCop4 : -mov.amountCop4;
    }

    return _DayMetrics(
      includedItemizedSalesCop4: includedItemized,
      additionalItemizedSalesCop4: additionalItemized,
      knownCostRevenueCop4: knownCostRevenue,
      knownCostOfSalesCop4: knownCostOfSales,
      hasMissingItemCosts: hasMissingCosts,
      expectedCashCop4: expectedCash,
    );
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}

class _DayMetrics {
  final int includedItemizedSalesCop4;
  final int additionalItemizedSalesCop4;
  final int knownCostRevenueCop4;
  final int knownCostOfSalesCop4;
  final bool hasMissingItemCosts;
  final int expectedCashCop4;

  const _DayMetrics({
    required this.includedItemizedSalesCop4,
    required this.additionalItemizedSalesCop4,
    required this.knownCostRevenueCop4,
    required this.knownCostOfSalesCop4,
    required this.hasMissingItemCosts,
    required this.expectedCashCop4,
  });
}
