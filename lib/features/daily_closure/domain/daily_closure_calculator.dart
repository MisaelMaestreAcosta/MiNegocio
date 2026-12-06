import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';

/// Pure reconciliation rules preventing duplicate sales across partial and complete closures (RN02 / CA02 / CA03 / CA12).
class DailyClosureCalculator {
  const DailyClosureCalculator._();

  /// Reconciles declared totals against itemized counter sales for [businessDate].
  static DailyClosureReconciliation reconcile({
    required String businessDate,
    required DeclarationScope? declarationScope,
    required int declaredSalesCop4,
    required int includedItemizedSalesCop4,
    required int additionalItemizedSalesCop4,
    required int knownCostRevenueCop4,
    required int knownCostOfSalesCop4,
    required bool hasMissingItemCosts,
    required int expectedCashCop4,
    int? countedCashCop4,
    int? confirmedNequiSalesCop4,
    DailyClosure? currentClosure,
    List<DailyClosure> versionHistory = const [],
  }) {
    if (declaredSalesCop4 < 0) {
      throw ArgumentError.value(
        declaredSalesCop4,
        'declaredSalesCop4',
        'Declared sales cannot be negative.',
      );
    }

    final totalItemizedSalesCop4 =
        includedItemizedSalesCop4 + additionalItemizedSalesCop4;
    final supportedGrossProfitCop4 =
        knownCostRevenueCop4 - knownCostOfSalesCop4;
    final cashDifferenceCop4 = countedCashCop4 == null
        ? null
        : countedCashCop4 - expectedCashCop4;

    late final DailyClosureStatus status;
    late final int effectiveTotalSalesCop4;
    late final int unitemizedSalesCop4;
    var discrepancyCop4 = 0;

    if (declarationScope == null) {
      effectiveTotalSalesCop4 = totalItemizedSalesCop4;
      unitemizedSalesCop4 = 0;
      status = totalItemizedSalesCop4 == 0
          ? DailyClosureStatus.noInformation
          : DailyClosureStatus.open;
    } else {
      switch (declarationScope) {
        case DeclarationScope.totalDaySales:
          effectiveTotalSalesCop4 =
              declaredSalesCop4 + additionalItemizedSalesCop4;
          if (includedItemizedSalesCop4 > declaredSalesCop4) {
            discrepancyCop4 = includedItemizedSalesCop4 - declaredSalesCop4;
            unitemizedSalesCop4 = 0;
            status = DailyClosureStatus.discrepancyReview;
          } else {
            unitemizedSalesCop4 =
                declaredSalesCop4 - includedItemizedSalesCop4;
            status = unitemizedSalesCop4 > 0
                ? DailyClosureStatus.partial
                : DailyClosureStatus.complete;
          }
        case DeclarationScope.additionalOnly:
          unitemizedSalesCop4 = declaredSalesCop4;
          effectiveTotalSalesCop4 = totalItemizedSalesCop4 + declaredSalesCop4;
          status = declaredSalesCop4 > 0
              ? DailyClosureStatus.partial
              : DailyClosureStatus.complete;
        case DeclarationScope.detailedOnly:
          unitemizedSalesCop4 = 0;
          effectiveTotalSalesCop4 = totalItemizedSalesCop4;
          status = totalItemizedSalesCop4 > 0
              ? DailyClosureStatus.complete
              : DailyClosureStatus.open;
        case DeclarationScope.zeroConfirmed:
          if (totalItemizedSalesCop4 > 0) {
            discrepancyCop4 = totalItemizedSalesCop4;
            effectiveTotalSalesCop4 = totalItemizedSalesCop4;
            unitemizedSalesCop4 = 0;
            status = DailyClosureStatus.discrepancyReview;
          } else {
            effectiveTotalSalesCop4 = 0;
            unitemizedSalesCop4 = 0;
            status = DailyClosureStatus.confirmedZeroSales;
          }
      }
    }

    return DailyClosureReconciliation(
      businessDate: businessDate,
      status: status,
      declarationScope: declarationScope,
      declaredSalesCop4: declaredSalesCop4,
      includedItemizedSalesCop4: includedItemizedSalesCop4,
      additionalItemizedSalesCop4: additionalItemizedSalesCop4,
      totalItemizedSalesCop4: totalItemizedSalesCop4,
      effectiveTotalSalesCop4: effectiveTotalSalesCop4,
      unitemizedSalesCop4: unitemizedSalesCop4,
      discrepancyCop4: discrepancyCop4,
      knownCostRevenueCop4: knownCostRevenueCop4,
      knownCostOfSalesCop4: knownCostOfSalesCop4,
      supportedGrossProfitCop4: supportedGrossProfitCop4,
      hasMissingItemCosts: hasMissingItemCosts,
      expectedCashCop4: expectedCashCop4,
      countedCashCop4: countedCashCop4,
      cashDifferenceCop4: cashDifferenceCop4,
      confirmedNequiSalesCop4: confirmedNequiSalesCop4,
      currentClosure: currentClosure,
      versionHistory: versionHistory,
    );
  }
}
