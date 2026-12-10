import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';

/// Coverage and reconciliation status for a business date (RN02 / CA02 / CA12).
enum DailyClosureStatus {
  noInformation('NO_INFORMATION'),
  open('OPEN'),
  partial('PARTIAL'),
  complete('COMPLETE'),
  confirmedZeroSales('CONFIRMED_ZERO_SALES'),
  discrepancyReview('DISCREPANCY_REVIEW');

  final String dbValue;

  const DailyClosureStatus(this.dbValue);

  static DailyClosureStatus fromDb(String raw) {
    return DailyClosureStatus.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => DailyClosureStatus.open,
    );
  }
}

/// Scope declared by the store owner when closing or correcting a day (RN02).
enum DeclarationScope {
  totalDaySales('TOTAL_DAY_SALES'),
  additionalOnly('ADDITIONAL_ONLY'),
  detailedOnly('DETAILED_ONLY'),
  zeroConfirmed('ZERO_CONFIRMED');

  final String dbValue;

  const DeclarationScope(this.dbValue);

  static DeclarationScope fromDb(String raw) {
    return DeclarationScope.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => DeclarationScope.totalDaySales,
    );
  }
}

/// Complete live reconciliation snapshot for a given [businessDate] (YYYY-MM-DD).
class DailyClosureReconciliation {
  final String businessDate;
  final DailyClosureStatus status;
  final DeclarationScope? declarationScope;
  final int declaredSalesCop4;
  final int includedItemizedSalesCop4;
  final int additionalItemizedSalesCop4;
  final int totalItemizedSalesCop4;
  final int effectiveTotalSalesCop4;
  final int unitemizedSalesCop4;
  final int discrepancyCop4;
  final int knownCostRevenueCop4;
  final int knownCostOfSalesCop4;
  final int supportedGrossProfitCop4;
  final bool hasMissingItemCosts;
  final int expectedCashCop4;
  final int? countedCashCop4;
  final int? cashDifferenceCop4;
  final int? confirmedNequiSalesCop4;
  final DailyClosure? currentClosure;
  final List<DailyClosure> versionHistory;

  const DailyClosureReconciliation({
    required this.businessDate,
    required this.status,
    required this.declarationScope,
    required this.declaredSalesCop4,
    required this.includedItemizedSalesCop4,
    required this.additionalItemizedSalesCop4,
    required this.totalItemizedSalesCop4,
    required this.effectiveTotalSalesCop4,
    required this.unitemizedSalesCop4,
    required this.discrepancyCop4,
    required this.knownCostRevenueCop4,
    required this.knownCostOfSalesCop4,
    required this.supportedGrossProfitCop4,
    required this.hasMissingItemCosts,
    required this.expectedCashCop4,
    required this.countedCashCop4,
    required this.cashDifferenceCop4,
    required this.confirmedNequiSalesCop4,
    required this.currentClosure,
    required this.versionHistory,
  });

  Money get declaredSales => Money.fromCop4(declaredSalesCop4);
  Money get totalItemizedSales => Money.fromCop4(totalItemizedSalesCop4);
  Money get effectiveTotalSales => Money.fromCop4(effectiveTotalSalesCop4);
  Money get unitemizedSales => Money.fromCop4(unitemizedSalesCop4);
  Money get discrepancy => Money.fromCop4(discrepancyCop4);
  Money get knownCostRevenue => Money.fromCop4(knownCostRevenueCop4);
  Money get knownCostOfSales => Money.fromCop4(knownCostOfSalesCop4);
  Money get supportedGrossProfit => Money.fromCop4(supportedGrossProfitCop4);
  Money get expectedCash => Money.fromCop4(expectedCashCop4);
  Money? get countedCash =>
      countedCashCop4 == null ? null : Money.fromCop4(countedCashCop4!);
  Money? get cashDifference =>
      cashDifferenceCop4 == null ? null : Money.fromCop4(cashDifferenceCop4!);
  Money? get confirmedNequiSales => confirmedNequiSalesCop4 == null
      ? null
      : Money.fromCop4(confirmedNequiSalesCop4!);
}
