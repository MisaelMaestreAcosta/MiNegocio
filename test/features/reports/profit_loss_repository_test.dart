import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/daily_closure/data/daily_closure_repository.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/finance/data/cash_repository.dart';
import 'package:mi_negocio/features/finance/data/expenses_repository.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/purchases/data/purchases_repository.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';
import 'package:mi_negocio/features/reports/data/profit_loss_repository.dart';
import 'package:mi_negocio/features/reports/data/report_exporter.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  late AppDatabase db;
  late InventoryRepository inventoryRepo;
  late PurchasesRepository purchasesRepo;
  late SalesRepository salesRepo;
  late DailyClosureRepository closureRepo;
  late ExpensesRepository expensesRepo;
  late CashRepository cashRepo;
  late ProfitLossRepository reportRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    inventoryRepo = InventoryRepository(db);
    purchasesRepo = PurchasesRepository(db);
    salesRepo = SalesRepository(db);
    closureRepo = DailyClosureRepository(db);
    expensesRepo = ExpensesRepository(db);
    cashRepo = CashRepository(db);
    reportRepo = ProfitLossRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'CA02/CA03/CA07/RN02/RN05: computes P&L without duplicating sales, allocates shared %, deducts losses, ignores purchases & owner transfers',
    () async {
      const day1 = '2026-12-08';
      const day2 = '2026-12-09';

      final cuadernoId = await inventoryRepo.saveProduct(
        name: 'Cuaderno argollado',
        salePrice: const Money.fromPesos(10000),
        unitCost: const Money.fromPesos(6000),
        initialStockMilli: Quantity.fromUnits(20).milli,
      );
      final resmaId = await inventoryRepo.saveProduct(
        name: 'Resma papel carta',
        salePrice: const Money.fromPesos(15000),
        unitCost: const Money.fromPesos(5000),
        initialStockMilli: Quantity.fromUnits(10).milli,
      );

      // Day 1: 60,000 itemized sale (cost 36,000) included inside 100,000 declared closure.
      await salesRepo.recordSale(
        operationKey: 'rep-sale-d1',
        saleDate: day1,
        lines: [
          SaleLineDraft(
            lineType: SaleLineType.product,
            productId: cuadernoId,
            itemName: 'Cuaderno argollado',
            quantityMilli: Quantity.fromUnits(6).milli,
            unitPriceCop4: const Money.fromPesos(10000).cop4,
          ),
        ],
        paymentMethod: SalePaymentMethod.cash,
      );
      await closureRepo.saveDailyClosure(
        businessDate: day1,
        scope: DeclarationScope.totalDaySales,
        declaredSalesCop4: const Money.fromPesos(100000).cop4,
      );

      // Day 2: 50,000 itemized sale (cost 30,000), closed as detailed only.
      await salesRepo.recordSale(
        operationKey: 'rep-sale-d2',
        saleDate: day2,
        lines: [
          SaleLineDraft(
            lineType: SaleLineType.product,
            productId: cuadernoId,
            itemName: 'Cuaderno argollado',
            quantityMilli: Quantity.fromUnits(5).milli,
            unitPriceCop4: const Money.fromPesos(10000).cop4,
          ),
        ],
        paymentMethod: SalePaymentMethod.cash,
      );
      await closureRepo.saveDailyClosure(
        businessDate: day2,
        scope: DeclarationScope.detailedOnly,
      );

      // Day 2 shared electricity 100,000 @ 30% -> 30,000 expense + absorbed ink -> 0 expense.
      final lightCatId = await expensesRepo.saveCategory(
        name: 'Energía eléctrica',
        isSharedByDefault: true,
        defaultBusinessShareBps: 3000,
      );
      final inkCatId = await expensesRepo.saveCategory(name: 'Insumos');
      await expensesRepo.recordExpense(
        operationKey: 'rep-exp-light',
        categoryId: lightCatId,
        expenseDate: day2,
        description: 'Luz compartida',
        totalBillCop4: const Money.fromPesos(100000).cop4,
        businessShareBps: 3000,
        allocationBasis: 'Acuerdo 30%',
        paidFrom: ExpensePaymentSource.personalHome,
      );
      await expensesRepo.recordExpense(
        operationKey: 'rep-exp-ink',
        categoryId: inkCatId,
        expenseDate: day2,
        description: 'Tinta absorbida en costo',
        totalBillCop4: const Money.fromPesos(25000).cop4,
        absorbedInProductCost: true,
        paidFrom: ExpensePaymentSource.personalHome,
      );

      // Day 2 damage loss: 2 Resmas @ 5,000 = 10,000 COP.
      await inventoryRepo.recordStockAdjustment(
        productId: resmaId,
        type: StockMovementType.damage,
        quantityDeltaMilli: -Quantity.fromUnits(2).milli,
        reason: 'Humedad en bodega',
        movementDate: day2,
      );

      // Day 2 merchandise purchase: 16 Resmas for 80,000 COP (NOT an expense or loss).
      await purchasesRepo.recordPurchase(
        operationKey: 'rep-purch-resma',
        purchaseDate: day2,
        lines: [
          PurchaseLineDraft(
            productId: resmaId,
            productName: 'Resma papel carta',
            presentationQtyMilli: Quantity.fromUnits(16).milli,
            unitsPerPresentationMilli: Quantity.scale,
            lineCostCop4: const Money.fromPesos(80000).cop4,
          ),
        ],
        paymentMethod: PurchasePaymentMethod.cash,
      );

      // Day 2 owner contribution: 50,000 COP (isolated from revenue/profit).
      await cashRepo.recordMoneyMovement(
        operationKey: 'rep-owner-in',
        movementDate: day2,
        account: MoneyAccount.cashDrawer,
        direction: MoneyDirection.inflow,
        category: MoneyMovementCategory.ownerContribution,
        amountCop4: const Money.fromPesos(50000).cop4,
      );

      final report = await reportRepo.loadReport(
        const ReportDateRange(
          startDate: day1,
          endDate: day2,
          preset: ProfitLossPeriodPreset.custom,
        ),
      );

      expect(report.totalEffectiveSalesCop4, const Money.fromPesos(150000).cop4);
      expect(report.itemizedSalesCop4, const Money.fromPesos(110000).cop4);
      expect(report.unitemizedSalesCop4, const Money.fromPesos(40000).cop4);
      expect(report.supportedGrossProfitCop4, const Money.fromPesos(44000).cop4);
      expect(
        report.allocatedBusinessExpensesCop4,
        const Money.fromPesos(30000).cop4,
      );
      expect(report.inventoryLossesCop4, const Money.fromPesos(10000).cop4);
      expect(report.estimatedNetProfitCop4, const Money.fromPesos(4000).cop4);
      expect(
        report.cashFlow.ownerTransfersNetCop4,
        const Money.fromPesos(50000).cop4,
      );
      // Remaining stock: 9 Cuadernos @ 6,000 (54k) + 24 Resmas @ 5,000 (120k) = 174,000 COP.
      expect(
        report.inventoryValuation.totalAssetValueCop4,
        const Money.fromPesos(174000).cop4,
      );
      expect(report.reliability, ReportReliabilityStatus.partial);
      expect(report.completenessWarnings, isNotEmpty);

      // Verify CSV and PDF exporters cleanly.
      final csv = ReportExporter.buildProfitLossCsv(report);
      expect(csv.startsWith('\uFEFF'), isTrue);
      expect(csv, contains('RESUMEN DE GANANCIAS Y PERDIDAS'));
      expect(csv, contains('150000'));
      expect(csv, contains('4000'));

      final pdfBytes = await ReportExporter.buildProfitLossPdf(report);
      expect(pdfBytes.length, greaterThan(200));
      expect(ascii.decode(pdfBytes.take(4).toList()), '%PDF');
    },
  );

  test(
    'CA03/CA12/RN01: reports complete status, handles partial returns and ranks products vs services',
    () async {
      const day1 = '2026-12-08';
      const day2 = '2026-12-09';

      final pencilId = await inventoryRepo.saveProduct(
        name: 'Lápiz HB',
        salePrice: const Money.fromPesos(2000),
        unitCost: const Money.fromPesos(1000),
        initialStockMilli: Quantity.fromUnits(10).milli,
      );
      final printServiceId = await salesRepo.saveService(
        name: 'Impresión láser',
        defaultPriceCop4: const Money.fromPesos(1000).cop4,
        estimatedUnitCostCop4: const Money.fromPesos(200).cop4,
      );

      final saleResult = await salesRepo.recordSale(
        operationKey: 'rep-complete-sale',
        saleDate: day1,
        lines: [
          SaleLineDraft(
            lineType: SaleLineType.product,
            productId: pencilId,
            itemName: 'Lápiz HB',
            quantityMilli: Quantity.fromUnits(5).milli,
            unitPriceCop4: const Money.fromPesos(2000).cop4,
          ),
          SaleLineDraft(
            lineType: SaleLineType.service,
            serviceId: printServiceId,
            itemName: 'Impresión láser',
            quantityMilli: Quantity.fromUnits(10).milli,
            unitPriceCop4: const Money.fromPesos(1000).cop4,
          ),
        ],
        paymentMethod: SalePaymentMethod.cash,
      );

      final saleItems = await (db.select(
        db.saleItems,
      )..where((t) => t.saleId.equals(saleResult.saleId))).get();
      final pencilLine = saleItems.firstWhere((i) => i.productId == pencilId);

      // Refund 2 pencils (4,000 COP) -> net 3 pencils (revenue 6,000, cost 3,000, profit 3,000).
      await salesRepo.recordReturn(
        operationKey: 'rep-return-1',
        originalSaleId: saleResult.saleId,
        returnDate: day1,
        returnType: ReturnType.refund,
        refundMethod: RefundMethod.cash,
        lines: [
          ReturnLineDraft(
            originalSaleItemId: pencilLine.id,
            quantityReturnedMilli: Quantity.fromUnits(2).milli,
            itemCondition: ReturnedItemCondition.resellable,
            refundLineCop4: const Money.fromPesos(4000).cop4,
          ),
        ],
        reason: 'Cambio de opinión',
      );

      await closureRepo.saveDailyClosure(
        businessDate: day1,
        scope: DeclarationScope.detailedOnly,
      );
      await closureRepo.saveDailyClosure(
        businessDate: day2,
        scope: DeclarationScope.zeroConfirmed,
      );

      final report = await reportRepo.loadReport(
        const ReportDateRange(
          startDate: day1,
          endDate: day2,
          preset: ProfitLossPeriodPreset.custom,
        ),
      );

      expect(report.reliability, ReportReliabilityStatus.complete);
      expect(report.completenessWarnings, isEmpty);
      expect(report.completeDaysCount, 1);
      expect(report.confirmedZeroDaysCount, 1);
      expect(report.totalEffectiveSalesCop4, const Money.fromPesos(16000).cop4);
      expect(
        report.supportedGrossProfitCop4,
        const Money.fromPesos(11000).cop4,
      );
      expect(
        report.servicesPerformance.netRevenueCop4,
        const Money.fromPesos(10000).cop4,
      );
      expect(
        report.servicesPerformance.supportedGrossProfitCop4,
        const Money.fromPesos(8000).cop4,
      );
      expect(report.topSellingItems.first.itemName, 'Impresión láser');
      expect(report.mostProfitableItems.first.itemName, 'Impresión láser');
      expect(report.topSellingItems[1].netQuantityMilli, 3000);
    },
  );
}
