import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/daily_closure/data/daily_closure_repository.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  late AppDatabase db;
  late InventoryRepository inventoryRepo;
  late SalesRepository salesRepo;
  late DailyClosureRepository closureRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    inventoryRepo = InventoryRepository(db);
    salesRepo = SalesRepository(db);
    closureRepo = DailyClosureRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Partial day reconciliation without duplicating sales (CA02 / RN02)', () {
    test(
      'reconciles 100k declared vs 60k itemized, absorbs 10k included, adds 5k additional, and flags overflow',
      () async {
        const businessDate = '2026-12-05';
        final prodId = await inventoryRepo.saveProduct(
          name: 'Cuaderno profesional',
          salePrice: const Money.fromPesos(10000),
          unitCost: const Money.fromPesos(6000),
          initialStockMilli: Quantity.fromUnits(20).milli,
        );

        // Detailed sales = 60,000 COP (cost 36,000 COP).
        await salesRepo.recordSale(
          operationKey: 'ca02-sale-1',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Cuaderno profesional',
              quantityMilli: Quantity.fromUnits(6).milli,
              unitPriceCop4: const Money.fromPesos(10000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
        );

        // Owner declares 100,000 total day sales -> 60k itemized, 40k unitemized, 24k gross profit.
        final c1 = await closureRepo.saveDailyClosure(
          businessDate: businessDate,
          scope: DeclarationScope.totalDaySales,
          declaredSalesCop4: const Money.fromPesos(100000).cop4,
        );
        expect(c1.status, DailyClosureStatus.partial);
        expect(c1.effectiveTotalSales, const Money.fromPesos(100000));
        expect(c1.totalItemizedSales, const Money.fromPesos(60000));
        expect(c1.unitemizedSales, const Money.fromPesos(40000));
        expect(c1.supportedGrossProfit, const Money.fromPesos(24000));

        // Identify 10,000 already included -> itemized 70k, unitemized 30k, total stays 100k.
        await salesRepo.recordSale(
          operationKey: 'ca02-sale-2',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Cuaderno profesional',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(10000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
          closureInclusion: SaleClosureInclusion.includedInDeclared,
        );

        var live = await closureRepo.watchDailyReconciliation(businessDate).first;
        expect(live.effectiveTotalSales, const Money.fromPesos(100000));
        expect(live.totalItemizedSales, const Money.fromPesos(70000));
        expect(live.unitemizedSales, const Money.fromPesos(30000));
        expect(live.supportedGrossProfit, const Money.fromPesos(28000));

        // Explicitly record an additional sale excluded from the declared total (+5,000 -> 105,000 once).
        await salesRepo.recordSale(
          operationKey: 'ca02-sale-3',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Cuaderno profesional',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(5000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.nequi,
          closureInclusion: SaleClosureInclusion.additionalToDeclared,
        );

        live = await closureRepo.watchDailyReconciliation(businessDate).first;
        expect(live.effectiveTotalSales, const Money.fromPesos(105000));
        expect(live.unitemizedSales, const Money.fromPesos(30000));

        // If included itemized exceeds declared 100k -> DISCREPANCY_REVIEW.
        await salesRepo.recordSale(
          operationKey: 'ca02-sale-4',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Cuaderno profesional',
              quantityMilli: Quantity.fromUnits(4).milli,
              unitPriceCop4: const Money.fromPesos(10000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
          closureInclusion: SaleClosureInclusion.includedInDeclared,
        );

        live = await closureRepo.watchDailyReconciliation(businessDate).first;
        expect(live.status, DailyClosureStatus.discrepancyReview);
        expect(live.discrepancy, const Money.fromPesos(10000));
      },
    );
  });

  group('Complete day reconciliation (CA03)', () {
    test(
      'computes 40,000 gross profit on 100,000 sales and 60,000 confirmed cost',
      () async {
        const businessDate = '2026-12-06';
        final prodId = await inventoryRepo.saveProduct(
          name: 'Kit escolar',
          salePrice: const Money.fromPesos(100000),
          unitCost: const Money.fromPesos(60000),
          initialStockMilli: Quantity.fromUnits(5).milli,
        );

        await salesRepo.recordSale(
          operationKey: 'ca03-sale-1',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Kit escolar',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(100000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
        );

        final closure = await closureRepo.saveDailyClosure(
          businessDate: businessDate,
          scope: DeclarationScope.detailedOnly,
          countedCashCop4: const Money.fromPesos(100000).cop4,
        );

        expect(closure.status, DailyClosureStatus.complete);
        expect(closure.unitemizedSales, Money.zero);
        expect(closure.effectiveTotalSales, const Money.fromPesos(100000));
        expect(closure.knownCostOfSales, const Money.fromPesos(60000));
        expect(closure.supportedGrossProfit, const Money.fromPesos(40000));
        expect(closure.hasMissingItemCosts, isFalse);
        expect(closure.cashDifference, Money.zero);
      },
    );
  });

  group('No information vs confirmed zero sales & versioning (CA12 / RN02)', () {
    test(
      'distinguishes NO_INFORMATION from CONFIRMED_ZERO_SALES and versions reopens',
      () async {
        const businessDate = '2026-12-07';

        final beforeClosure =
            await closureRepo.watchDailyReconciliation(businessDate).first;
        expect(beforeClosure.status, DailyClosureStatus.noInformation);

        final zeroClosure = await closureRepo.saveDailyClosure(
          businessDate: businessDate,
          scope: DeclarationScope.zeroConfirmed,
        );
        expect(zeroClosure.status, DailyClosureStatus.confirmedZeroSales);
        expect(zeroClosure.currentClosure!.versionNumber, 1);

        // Reopening without a reason must fail.
        await expectLater(
          () => closureRepo.saveDailyClosure(
            businessDate: businessDate,
            scope: DeclarationScope.additionalOnly,
            declaredSalesCop4: const Money.fromPesos(15000).cop4,
            reopenReason: '  ',
          ),
          throwsArgumentError,
        );

        final v2 = await closureRepo.saveDailyClosure(
          businessDate: businessDate,
          scope: DeclarationScope.additionalOnly,
          declaredSalesCop4: const Money.fromPesos(15000).cop4,
          reopenReason: 'Se vendió papelería antes de cerrar',
        );

        expect(v2.status, DailyClosureStatus.partial);
        expect(v2.effectiveTotalSales, const Money.fromPesos(15000));
        expect(v2.currentClosure!.versionNumber, 2);
        expect(
          v2.currentClosure!.previousClosureId,
          zeroClosure.currentClosure!.id,
        );
        expect(v2.versionHistory, hasLength(2));
      },
    );
  });
}
