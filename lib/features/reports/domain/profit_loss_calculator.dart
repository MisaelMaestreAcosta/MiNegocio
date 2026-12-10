import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_calculator.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

/// Pure integer P&L, cash-flow separation and commercial rankings calculator (RN02 / RN04 / RN05 / CA02 / CA03 / CA07).
class ProfitLossCalculator {
  const ProfitLossCalculator._();

  /// Computes a full [ProfitLossReport] across [range] without duplicating daily sales.
  static ProfitLossReport compute({
    required ReportDateRange range,
    required List<DailyClosure> currentClosures,
    required List<Sale> sales,
    required List<SaleItem> saleItems,
    required List<SaleReturnItem> returnItems,
    required List<Expense> expenses,
    required List<ExpenseCategory> expenseCategories,
    required List<InventoryMovement> inventoryMovements,
    required List<Product> activeProducts,
    required List<MoneyMovement> moneyMovements,
  }) {
    final periodSales = sales
        .where((s) => range.containsDate(s.saleDate))
        .toList();
    final salesByDate = <String, List<Sale>>{};
    final validSaleIds = <String>{};
    for (final sale in periodSales) {
      salesByDate.putIfAbsent(sale.saleDate, () => []).add(sale);
      if (sale.status != SaleStatus.voided.dbValue) {
        validSaleIds.add(sale.id);
      }
    }

    final currentClosureByDate = <String, DailyClosure>{};
    for (final closure in currentClosures) {
      if (closure.isCurrent && range.containsDate(closure.businessDate)) {
        currentClosureByDate[closure.businessDate] = closure;
      }
    }

    final itemsBySale = <String, List<SaleItem>>{};
    for (final item in saleItems) {
      if (validSaleIds.contains(item.saleId)) {
        itemsBySale.putIfAbsent(item.saleId, () => []).add(item);
      }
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

    final periodExpenses = expenses
        .where((e) => range.containsDate(e.expenseDate))
        .toList();
    final allocatedExpensesByDate = <String, int>{};
    final categoryById = {for (final c in expenseCategories) c.id: c.name};
    final categoryTotals = <String, ({int amountCop4, int count})>{};

    var allocatedBusinessExpensesCop4 = 0;
    var pendingAllocationExpensesCount = 0;
    var pendingAllocationTotalBillCop4 = 0;

    for (final expense in periodExpenses) {
      final status = ExpenseAllocationStatus.fromDb(expense.allocationStatus);
      if (status == ExpenseAllocationStatus.allocated &&
          expense.businessAmountCop4 != null) {
        final amount = expense.businessAmountCop4!;
        allocatedBusinessExpensesCop4 += amount;
        allocatedExpensesByDate[expense.expenseDate] =
            (allocatedExpensesByDate[expense.expenseDate] ?? 0) + amount;
        final catName = categoryById[expense.categoryId] ?? 'Sin categoría';
        final prev = categoryTotals[catName];
        categoryTotals[catName] = (
          amountCop4: (prev?.amountCop4 ?? 0) + amount,
          count: (prev?.count ?? 0) + 1,
        );
      } else if (status == ExpenseAllocationStatus.pendingAllocation) {
        pendingAllocationExpensesCount++;
        pendingAllocationTotalBillCop4 += expense.totalBillCop4;
      }
    }

    final expensesByCategory =
        categoryTotals.entries
            .map(
              (entry) => ExpenseCategoryBreakdown(
                categoryName: entry.key,
                businessAmountCop4: entry.value.amountCop4,
                expenseCount: entry.value.count,
              ),
            )
            .toList()
          ..sort(
            (a, b) => b.businessAmountCop4.compareTo(a.businessAmountCop4),
          );

    // Reconcile every calendar day in range to prevent double-counting declared vs itemized sales.
    var totalEffectiveSalesCop4 = 0;
    var itemizedSalesCop4 = 0;
    var unitemizedSalesCop4 = 0;
    var knownCostRevenueCop4 = 0;
    var knownCostOfSalesCop4 = 0;
    var supportedGrossProfitCop4 = 0;
    var hasMissingItemCosts = false;

    var completeDaysCount = 0;
    var partialDaysCount = 0;
    var openDaysCount = 0;
    var confirmedZeroDaysCount = 0;
    var noInfoDaysCount = 0;
    var discrepancyDaysCount = 0;

    final dailyBreakdown = <DailyProfitPoint>[];
    for (final isoDate in range.enumerateIsoDates()) {
      final daySales = salesByDate[isoDate] ?? const <Sale>[];
      var includedItemized = 0;
      var additionalItemized = 0;
      var dayKnownRevenue = 0;
      var dayKnownCost = 0;
      var dayMissingCosts = false;

      for (final sale in daySales) {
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
            dayMissingCosts = true;
            continue;
          }

          dayKnownRevenue += netRevenueCop4;
          dayKnownCost += _multiplyMilliByCop4(netQtyMilli, unitCost);
        }
      }

      final closure = currentClosureByDate[isoDate];
      final scope = closure == null
          ? null
          : DeclarationScope.fromDb(closure.declarationScope);
      final reconciliation = DailyClosureCalculator.reconcile(
        businessDate: isoDate,
        declarationScope: scope,
        declaredSalesCop4: closure?.declaredSalesCop4 ?? 0,
        includedItemizedSalesCop4: includedItemized,
        additionalItemizedSalesCop4: additionalItemized,
        knownCostRevenueCop4: dayKnownRevenue,
        knownCostOfSalesCop4: dayKnownCost,
        hasMissingItemCosts: dayMissingCosts,
        expectedCashCop4: 0,
        currentClosure: closure,
      );

      totalEffectiveSalesCop4 += reconciliation.effectiveTotalSalesCop4;
      itemizedSalesCop4 += reconciliation.totalItemizedSalesCop4;
      unitemizedSalesCop4 += reconciliation.unitemizedSalesCop4;
      knownCostRevenueCop4 += reconciliation.knownCostRevenueCop4;
      knownCostOfSalesCop4 += reconciliation.knownCostOfSalesCop4;
      supportedGrossProfitCop4 += reconciliation.supportedGrossProfitCop4;
      if (dayMissingCosts) hasMissingItemCosts = true;

      switch (reconciliation.status) {
        case DailyClosureStatus.complete:
          completeDaysCount++;
        case DailyClosureStatus.partial:
          partialDaysCount++;
        case DailyClosureStatus.open:
          openDaysCount++;
        case DailyClosureStatus.confirmedZeroSales:
          confirmedZeroDaysCount++;
        case DailyClosureStatus.noInformation:
          noInfoDaysCount++;
        case DailyClosureStatus.discrepancyReview:
          discrepancyDaysCount++;
      }

      dailyBreakdown.add(
        DailyProfitPoint(
          date: isoDate,
          status: reconciliation.status,
          effectiveSalesCop4: reconciliation.effectiveTotalSalesCop4,
          supportedGrossProfitCop4: reconciliation.supportedGrossProfitCop4,
          allocatedExpensesCop4: allocatedExpensesByDate[isoDate] ?? 0,
        ),
      );
    }

    // Inventory losses (damage / loss) in period; purchases are never expensed directly.
    var inventoryLossesCop4 = 0;
    var unvaluedLossesCount = 0;
    for (final movement in inventoryMovements) {
      if (!range.containsDate(movement.movementDate)) continue;
      if (movement.movementType != StockMovementType.damage.dbValue &&
          movement.movementType != StockMovementType.loss.dbValue) {
        continue;
      }

      final absQtyMilli = movement.quantityDeltaMilli.abs();
      if (absQtyMilli == 0) continue;
      final unitCost = movement.unitCostCop4;
      if (unitCost == null) {
        unvaluedLossesCount++;
        continue;
      }
      inventoryLossesCop4 += _multiplyMilliByCop4(absQtyMilli, unitCost);
    }

    final estimatedNetProfitCop4 =
        supportedGrossProfitCop4 -
        allocatedBusinessExpensesCop4 -
        inventoryLossesCop4;

    final supportedGrossMarginPercent = knownCostRevenueCop4 > 0
        ? (supportedGrossProfitCop4 * 100.0) / knownCostRevenueCop4
        : null;
    final estimatedNetMarginPercent = totalEffectiveSalesCop4 > 0
        ? (estimatedNetProfitCop4 * 100.0) / totalEffectiveSalesCop4
        : null;

    // Commercial item rankings and service summary net of returns.
    final itemAccumulators = <String, _ItemAccumulator>{};
    var serviceLineCount = 0;
    var serviceQtyMilli = 0;
    var serviceRevenueCop4 = 0;
    var serviceKnownCostCop4 = 0;
    var serviceKnownCostRevenueCop4 = 0;
    var serviceHasPendingCost = false;

    for (final sale in periodSales) {
      if (sale.status == SaleStatus.voided.dbValue) continue;
      for (final item in itemsBySale[sale.id] ?? const <SaleItem>[]) {
        final returnedQtyMilli = returnedQtyByItem[item.id] ?? 0;
        final refundedCop4 = refundedAmtByItem[item.id] ?? 0;
        final netQtyMilli = item.quantityMilli - returnedQtyMilli;
        final netRevenueCop4 = item.lineSubtotalCop4 - refundedCop4;
        if (netQtyMilli <= 0) continue;

        final lineType = SaleLineType.fromDb(item.lineType);
        final unitCost = item.unitCostSnapshotCop4;
        final hasCost =
            unitCost != null &&
            item.costStatus != SaleItemCostStatus.pending.dbValue;
        final lineCostCop4 = hasCost
            ? _multiplyMilliByCop4(netQtyMilli, unitCost)
            : null;

        if (lineType == SaleLineType.service) {
          serviceLineCount++;
          serviceQtyMilli += netQtyMilli;
          serviceRevenueCop4 += netRevenueCop4;
          if (lineCostCop4 != null) {
            serviceKnownCostRevenueCop4 += netRevenueCop4;
            serviceKnownCostCop4 += lineCostCop4;
          } else {
            serviceHasPendingCost = true;
          }
        }

        final groupTarget =
            item.productId ??
            item.serviceId ??
            item.itemNameSnapshot.trim().toLowerCase();
        final key = '${lineType.dbValue}:$groupTarget';
        final acc = itemAccumulators.putIfAbsent(
          key,
          () => _ItemAccumulator(
            key: key,
            itemName: item.itemNameSnapshot,
            lineType: lineType,
          ),
        );
        acc.netQuantityMilli += netQtyMilli;
        acc.netRevenueCop4 += netRevenueCop4;
        if (lineCostCop4 != null) {
          acc.knownCostRevenueCop4 += netRevenueCop4;
          acc.knownCostCop4 += lineCostCop4;
          acc.hasAnyKnownCost = true;
        } else {
          acc.hasPendingCost = true;
        }
      }
    }

    final itemRows = itemAccumulators.values.map((acc) {
      final grossProfit = acc.hasAnyKnownCost
          ? acc.knownCostRevenueCop4 - acc.knownCostCop4
          : null;
      return ItemPerformanceRow(
        key: acc.key,
        itemName: acc.itemName,
        lineType: acc.lineType,
        netQuantityMilli: acc.netQuantityMilli,
        netRevenueCop4: acc.netRevenueCop4,
        knownCostCop4: acc.hasAnyKnownCost ? acc.knownCostCop4 : null,
        grossProfitCop4: grossProfit,
        hasPendingCost: acc.hasPendingCost,
      );
    }).toList();

    final topSellingItems = [...itemRows]
      ..sort((a, b) {
        final revCmp = b.netRevenueCop4.compareTo(a.netRevenueCop4);
        if (revCmp != 0) return revCmp;
        return b.netQuantityMilli.compareTo(a.netQuantityMilli);
      });

    final mostProfitableItems =
        itemRows.where((r) => r.grossProfitCop4 != null).toList()
          ..sort((a, b) => b.grossProfitCop4!.compareTo(a.grossProfitCop4!));

    final servicesPerformance = ServicePerformanceSummary(
      lineCount: serviceLineCount,
      netQuantityMilli: serviceQtyMilli,
      netRevenueCop4: serviceRevenueCop4,
      knownCostCop4: serviceKnownCostCop4,
      supportedGrossProfitCop4:
          serviceKnownCostRevenueCop4 - serviceKnownCostCop4,
      hasPendingCost: serviceHasPendingCost,
    );

    // Cash flow vs owner movements (never mixed into sales/profit).
    var commercialInflowsCop4 = 0;
    var commercialOutflowsCop4 = 0;
    var ownerContributionsCop4 = 0;
    var ownerWithdrawalsCop4 = 0;
    var pendingNequiCount = 0;

    for (final mov in moneyMovements) {
      if (!range.containsDate(mov.movementDate)) continue;
      final category = MoneyMovementCategory.fromDb(mov.category);
      switch (category) {
        case MoneyMovementCategory.salePayment:
          if (mov.direction == MoneyDirection.inflow.dbValue) {
            commercialInflowsCop4 += mov.amountCop4;
          }
        case MoneyMovementCategory.saleRefund:
        case MoneyMovementCategory.purchasePayment:
        case MoneyMovementCategory.businessExpense:
          if (mov.direction == MoneyDirection.outflow.dbValue) {
            commercialOutflowsCop4 += mov.amountCop4;
          }
        case MoneyMovementCategory.ownerContribution:
          if (mov.direction == MoneyDirection.inflow.dbValue) {
            ownerContributionsCop4 += mov.amountCop4;
          }
        case MoneyMovementCategory.ownerWithdrawal:
          if (mov.direction == MoneyDirection.outflow.dbValue) {
            ownerWithdrawalsCop4 += mov.amountCop4;
          }
        case MoneyMovementCategory.pendingClassification:
          pendingNequiCount++;
        case MoneyMovementCategory.openingFloat:
        case MoneyMovementCategory.transferIn:
        case MoneyMovementCategory.transferOut:
        case MoneyMovementCategory.personalNonBusiness:
          break;
      }
    }

    final cashFlow = PeriodCashFlowSummary(
      commercialInflowsCop4: commercialInflowsCop4,
      commercialOutflowsCop4: commercialOutflowsCop4,
      netOperatingCashFlowCop4: commercialInflowsCop4 - commercialOutflowsCop4,
      ownerTransfersNetCop4: ownerContributionsCop4 - ownerWithdrawalsCop4,
      pendingNequiCount: pendingNequiCount,
    );

    // Current inventory asset valuation separated from operating profit/loss.
    var totalAssetValueCop4 = 0;
    var valuedProductsCount = 0;
    var missingCostProductsCount = 0;
    var lowStockProductsCount = 0;

    for (final product in activeProducts) {
      if (!product.isActive) continue;
      if (product.minStockMilli > 0 &&
          product.currentStockMilli <= product.minStockMilli) {
        lowStockProductsCount++;
      }
      final unitCost = product.currentUnitCostCop4;
      if (unitCost == null) {
        missingCostProductsCount++;
        continue;
      }
      valuedProductsCount++;
      if (product.currentStockMilli > 0) {
        totalAssetValueCop4 += _multiplyMilliByCop4(
          product.currentStockMilli,
          unitCost,
        );
      }
    }

    final inventoryValuation = InventoryValuationSummary(
      totalAssetValueCop4: totalAssetValueCop4,
      valuedProductsCount: valuedProductsCount,
      missingCostProductsCount: missingCostProductsCount,
      lowStockProductsCount: lowStockProductsCount,
    );

    final warnings = <String>[];
    if (unitemizedSalesCop4 > 0) {
      warnings.add(
        'Hay ${Money.fromCop4(unitemizedSalesCop4).formatCop()} en ventas globales sin desglose; la ganancia bruta solo respalda los ítems detallados.',
      );
    }
    if (hasMissingItemCosts) {
      warnings.add(
        'Existen ventas detalladas con costo unitario pendiente de confirmar.',
      );
    }
    if (pendingAllocationExpensesCount > 0) {
      warnings.add(
        'Hay $pendingAllocationExpensesCount gasto(s) compartido(s) pendiente(s) de definir el % del negocio.',
      );
    }
    if (unvaluedLossesCount > 0) {
      warnings.add(
        'Hay $unvaluedLossesCount salida(s) por daño o pérdida sin costo unitario valorado.',
      );
    }
    if (discrepancyDaysCount > 0) {
      warnings.add(
        'Hay $discrepancyDaysCount día(s) con discrepancia entre el total declarado y las ventas detalladas.',
      );
    }
    if (openDaysCount > 0) {
      warnings.add(
        'Hay $openDaysCount día(s) con ventas abiertas aún sin cierre diario confirmado.',
      );
    }

    final hasAnyCommercialActivity =
        totalEffectiveSalesCop4 > 0 ||
        allocatedBusinessExpensesCop4 > 0 ||
        pendingAllocationExpensesCount > 0 ||
        inventoryLossesCop4 > 0 ||
        unvaluedLossesCount > 0 ||
        commercialInflowsCop4 > 0 ||
        commercialOutflowsCop4 > 0;

    final ReportReliabilityStatus reliability;
    if (!hasAnyCommercialActivity &&
        confirmedZeroDaysCount == 0 &&
        completeDaysCount == 0) {
      reliability = ReportReliabilityStatus.noData;
    } else if (warnings.isEmpty &&
        partialDaysCount == 0 &&
        noInfoDaysCount == 0) {
      reliability = ReportReliabilityStatus.complete;
    } else {
      if (noInfoDaysCount > 0) {
        warnings.add(
          'Hay $noInfoDaysCount día(s) del rango sin información ni cierre en cero confirmado.',
        );
      }
      reliability = ReportReliabilityStatus.partial;
    }

    return ProfitLossReport(
      range: range,
      reliability: reliability,
      completenessWarnings: warnings,
      totalEffectiveSalesCop4: totalEffectiveSalesCop4,
      itemizedSalesCop4: itemizedSalesCop4,
      unitemizedSalesCop4: unitemizedSalesCop4,
      knownCostRevenueCop4: knownCostRevenueCop4,
      knownCostOfSalesCop4: knownCostOfSalesCop4,
      supportedGrossProfitCop4: supportedGrossProfitCop4,
      supportedGrossMarginPercent: supportedGrossMarginPercent,
      allocatedBusinessExpensesCop4: allocatedBusinessExpensesCop4,
      pendingAllocationExpensesCount: pendingAllocationExpensesCount,
      pendingAllocationTotalBillCop4: pendingAllocationTotalBillCop4,
      inventoryLossesCop4: inventoryLossesCop4,
      unvaluedLossesCount: unvaluedLossesCount,
      estimatedNetProfitCop4: estimatedNetProfitCop4,
      estimatedNetMarginPercent: estimatedNetMarginPercent,
      completeDaysCount: completeDaysCount,
      partialDaysCount: partialDaysCount,
      openDaysCount: openDaysCount,
      confirmedZeroDaysCount: confirmedZeroDaysCount,
      noInfoDaysCount: noInfoDaysCount,
      discrepancyDaysCount: discrepancyDaysCount,
      expensesByCategory: expensesByCategory,
      cashFlow: cashFlow,
      inventoryValuation: inventoryValuation,
      topSellingItems: topSellingItems.take(10).toList(),
      mostProfitableItems: mostProfitableItems.take(10).toList(),
      servicesPerformance: servicesPerformance,
      dailyBreakdown: dailyBreakdown,
    );
  }

  static int _multiplyMilliByCop4(int qtyMilli, int unitCostCop4) {
    final numerator =
        BigInt.from(qtyMilli) * BigInt.from(unitCostCop4) +
        BigInt.from(Quantity.scale ~/ 2);
    return (numerator ~/ BigInt.from(Quantity.scale)).toInt();
  }
}

class _ItemAccumulator {
  _ItemAccumulator({
    required this.key,
    required this.itemName,
    required this.lineType,
  });

  final String key;
  final String itemName;
  final SaleLineType lineType;
  int netQuantityMilli = 0;
  int netRevenueCop4 = 0;
  int knownCostRevenueCop4 = 0;
  int knownCostCop4 = 0;
  bool hasAnyKnownCost = false;
  bool hasPendingCost = false;
}
