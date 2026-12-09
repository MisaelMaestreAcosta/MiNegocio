import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

/// Quick date-range presets for the Profit & Loss and Commercial Reports screen.
enum ProfitLossPeriodPreset {
  today('Hoy'),
  last7Days('Últimos 7 días'),
  currentMonth('Este mes'),
  previousMonth('Mes anterior'),
  custom('Personalizado');

  const ProfitLossPeriodPreset(this.labelEs);

  final String labelEs;
}

/// Inclusive YYYY-MM-DD calendar date range for period reporting.
class ReportDateRange {
  const ReportDateRange({
    required this.startDate,
    required this.endDate,
    required this.preset,
  });

  final String startDate;
  final String endDate;
  final ProfitLossPeriodPreset preset;

  /// Builds an inclusive date range from a [ProfitLossPeriodPreset].
  factory ReportDateRange.forPreset(
    ProfitLossPeriodPreset preset, {
    DateTime? now,
  }) {
    final localNow = now ?? DateTime.now();
    final today = DateTime(localNow.year, localNow.month, localNow.day);

    return switch (preset) {
      ProfitLossPeriodPreset.today => ReportDateRange(
        startDate: formatIsoDate(today),
        endDate: formatIsoDate(today),
        preset: preset,
      ),
      ProfitLossPeriodPreset.last7Days => ReportDateRange(
        startDate: formatIsoDate(today.subtract(const Duration(days: 6))),
        endDate: formatIsoDate(today),
        preset: preset,
      ),
      ProfitLossPeriodPreset.currentMonth => ReportDateRange(
        startDate: formatIsoDate(DateTime(today.year, today.month, 1)),
        endDate: formatIsoDate(today),
        preset: preset,
      ),
      ProfitLossPeriodPreset.previousMonth => () {
        final prevMonthEnd = DateTime(today.year, today.month, 0);
        final prevMonthStart = DateTime(
          prevMonthEnd.year,
          prevMonthEnd.month,
          1,
        );
        return ReportDateRange(
          startDate: formatIsoDate(prevMonthStart),
          endDate: formatIsoDate(prevMonthEnd),
          preset: preset,
        );
      }(),
      ProfitLossPeriodPreset.custom => ReportDateRange(
        startDate: formatIsoDate(today),
        endDate: formatIsoDate(today),
        preset: preset,
      ),
    };
  }

  /// Enumerates every ISO date from [startDate] through [endDate] safely across DST changes.
  List<String> enumerateIsoDates() {
    final start = DateTime.parse(startDate);
    final end = DateTime.parse(endDate);
    var cursor = DateTime.utc(start.year, start.month, start.day);
    final endUtc = DateTime.utc(end.year, end.month, end.day);
    if (cursor.isAfter(endUtc)) return const [];

    final dates = <String>[];
    while (!cursor.isAfter(endUtc)) {
      dates.add(formatIsoDate(cursor));
      cursor = cursor.add(const Duration(days: 1));
    }
    return dates;
  }

  /// Returns true when [isoDate] falls inclusively inside `[startDate, endDate]`.
  bool containsDate(String isoDate) =>
      isoDate.compareTo(startDate) >= 0 && isoDate.compareTo(endDate) <= 0;
}

/// Overall accounting completeness classification for a period report (CA02 / CA03 / CA12).
enum ReportReliabilityStatus {
  complete('Datos completos'),
  partial('Resultado parcial / provisional'),
  noData('Sin información en el período');

  const ReportReliabilityStatus(this.labelEs);

  final String labelEs;
}

/// Aggregated business expenses grouped by category for a reporting period.
class ExpenseCategoryBreakdown {
  const ExpenseCategoryBreakdown({
    required this.categoryName,
    required this.businessAmountCop4,
    required this.expenseCount,
  });

  final String categoryName;
  final int businessAmountCop4;
  final int expenseCount;
}

/// Commercial performance row for a sold product or service net of returns.
class ItemPerformanceRow {
  const ItemPerformanceRow({
    required this.key,
    required this.itemName,
    required this.lineType,
    required this.netQuantityMilli,
    required this.netRevenueCop4,
    required this.knownCostCop4,
    required this.grossProfitCop4,
    required this.hasPendingCost,
  });

  final String key;
  final String itemName;
  final SaleLineType lineType;
  final int netQuantityMilli;
  final int netRevenueCop4;
  final int? knownCostCop4;
  final int? grossProfitCop4;
  final bool hasPendingCost;

  /// True when supported revenue minus known cost results in a loss.
  bool get isLoss => grossProfitCop4 != null && grossProfitCop4! < 0;
}

/// Aggregated revenue and margin performance for counter and custom services.
class ServicePerformanceSummary {
  const ServicePerformanceSummary({
    required this.lineCount,
    required this.netQuantityMilli,
    required this.netRevenueCop4,
    required this.knownCostCop4,
    required this.supportedGrossProfitCop4,
    required this.hasPendingCost,
  });

  final int lineCount;
  final int netQuantityMilli;
  final int netRevenueCop4;
  final int knownCostCop4;
  final int supportedGrossProfitCop4;
  final bool hasPendingCost;
}

/// Daily sales, gross profit and business expenses point for period trends.
class DailyProfitPoint {
  const DailyProfitPoint({
    required this.date,
    required this.status,
    required this.effectiveSalesCop4,
    required this.supportedGrossProfitCop4,
    required this.allocatedExpensesCop4,
  });

  final String date;
  final DailyClosureStatus status;
  final int effectiveSalesCop4;
  final int supportedGrossProfitCop4;
  final int allocatedExpensesCop4;
}

/// Operating cash inflows vs outflows and owner transfers isolated from profit (RN06 / CA08).
class PeriodCashFlowSummary {
  const PeriodCashFlowSummary({
    required this.commercialInflowsCop4,
    required this.commercialOutflowsCop4,
    required this.netOperatingCashFlowCop4,
    required this.ownerTransfersNetCop4,
    required this.pendingNequiCount,
  });

  final int commercialInflowsCop4;
  final int commercialOutflowsCop4;
  final int netOperatingCashFlowCop4;
  final int ownerTransfersNetCop4;
  final int pendingNequiCount;
}

/// Current active inventory valuation snapshot separated from period profit.
class InventoryValuationSummary {
  const InventoryValuationSummary({
    required this.totalAssetValueCop4,
    required this.valuedProductsCount,
    required this.missingCostProductsCount,
    required this.lowStockProductsCount,
  });

  final int totalAssetValueCop4;
  final int valuedProductsCount;
  final int missingCostProductsCount;
  final int lowStockProductsCount;
}

/// Complete Profit & Loss, Cash Flow separation and Commercial Rankings report.
class ProfitLossReport {
  const ProfitLossReport({
    required this.range,
    required this.reliability,
    required this.completenessWarnings,
    required this.totalEffectiveSalesCop4,
    required this.itemizedSalesCop4,
    required this.unitemizedSalesCop4,
    required this.knownCostRevenueCop4,
    required this.knownCostOfSalesCop4,
    required this.supportedGrossProfitCop4,
    required this.supportedGrossMarginPercent,
    required this.allocatedBusinessExpensesCop4,
    required this.pendingAllocationExpensesCount,
    required this.pendingAllocationTotalBillCop4,
    required this.inventoryLossesCop4,
    required this.unvaluedLossesCount,
    required this.estimatedNetProfitCop4,
    required this.estimatedNetMarginPercent,
    required this.completeDaysCount,
    required this.partialDaysCount,
    required this.openDaysCount,
    required this.confirmedZeroDaysCount,
    required this.noInfoDaysCount,
    required this.discrepancyDaysCount,
    required this.expensesByCategory,
    required this.cashFlow,
    required this.inventoryValuation,
    required this.topSellingItems,
    required this.mostProfitableItems,
    required this.servicesPerformance,
    required this.dailyBreakdown,
  });

  final ReportDateRange range;
  final ReportReliabilityStatus reliability;
  final List<String> completenessWarnings;

  final int totalEffectiveSalesCop4;
  final int itemizedSalesCop4;
  final int unitemizedSalesCop4;
  final int knownCostRevenueCop4;
  final int knownCostOfSalesCop4;
  final int supportedGrossProfitCop4;
  final double? supportedGrossMarginPercent;

  final int allocatedBusinessExpensesCop4;
  final int pendingAllocationExpensesCount;
  final int pendingAllocationTotalBillCop4;
  final int inventoryLossesCop4;
  final int unvaluedLossesCount;
  final int estimatedNetProfitCop4;
  final double? estimatedNetMarginPercent;

  final int completeDaysCount;
  final int partialDaysCount;
  final int openDaysCount;
  final int confirmedZeroDaysCount;
  final int noInfoDaysCount;
  final int discrepancyDaysCount;

  final List<ExpenseCategoryBreakdown> expensesByCategory;
  final PeriodCashFlowSummary cashFlow;
  final InventoryValuationSummary inventoryValuation;
  final List<ItemPerformanceRow> topSellingItems;
  final List<ItemPerformanceRow> mostProfitableItems;
  final ServicePerformanceSummary servicesPerformance;
  final List<DailyProfitPoint> dailyBreakdown;
}
