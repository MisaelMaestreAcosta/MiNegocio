import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  late AppDatabase db;
  late InventoryRepository inventoryRepo;
  late SalesRepository salesRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    inventoryRepo = InventoryRepository(db);
    salesRepo = SalesRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Returns, resellable vs damaged stock & idempotency (CA05 / RN03)', () {
    test(
      'restocks resellable return once, ignores duplicate retry, and keeps damaged out of stock',
      () async {
        final prodId = await inventoryRepo.saveProduct(
          name: 'Cuaderno cuadriculado',
          salePrice: const Money.fromPesos(6500),
          unitCost: const Money.fromPesos(3800),
          initialStockMilli: Quantity.fromUnits(10).milli,
        );

        final saleRes = await salesRepo.recordSale(
          operationKey: 'sale-ca05-1',
          saleDate: '2026-12-05',
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Cuaderno cuadriculado',
              quantityMilli: Quantity.fromUnits(2).milli,
              unitPriceCop4: const Money.fromPesos(6500).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
        );

        var product = (await inventoryRepo.watchProductSummaries().first).single;
        expect(product.currentStock, const Quantity.fromUnits(8));

        final saleItems = await db.select(db.saleItems).get();
        final saleItemId = saleItems.single.id;

        // Return 1 unit in resellable condition -> stock goes 8 -> 9.
        final ret1 = await salesRepo.recordReturn(
          operationKey: 'ret-ca05-1',
          originalSaleId: saleRes.saleId,
          returnDate: '2026-12-05',
          returnType: ReturnType.refund,
          refundMethod: RefundMethod.cash,
          lines: [
            ReturnLineDraft(
              originalSaleItemId: saleItemId,
              quantityReturnedMilli: Quantity.fromUnits(1).milli,
              itemCondition: ReturnedItemCondition.resellable,
              refundLineCop4: const Money.fromPesos(6500).cop4,
            ),
          ],
          reason: 'Cliente compró de más',
        );
        expect(ret1.wasDuplicate, isFalse);
        expect(ret1.newSaleNetTotalCop4, const Money.fromPesos(6500).cop4);

        // Retry exact same return operationKey -> must NOT restock again (CA05).
        final retDuplicate = await salesRepo.recordReturn(
          operationKey: 'ret-ca05-1',
          originalSaleId: saleRes.saleId,
          returnDate: '2026-12-05',
          returnType: ReturnType.refund,
          refundMethod: RefundMethod.cash,
          lines: [
            ReturnLineDraft(
              originalSaleItemId: saleItemId,
              quantityReturnedMilli: Quantity.fromUnits(1).milli,
              itemCondition: ReturnedItemCondition.resellable,
              refundLineCop4: const Money.fromPesos(6500).cop4,
            ),
          ],
          reason: 'Cliente compró de más',
        );
        expect(retDuplicate.wasDuplicate, isTrue);

        product = (await inventoryRepo.watchProductSummaries().first).single;
        expect(product.currentStock, const Quantity.fromUnits(9));

        final returnItems = await db.select(db.saleReturnItems).get();
        expect(
          returnItems.single.reversedUnitCostCop4,
          const Money.fromPesos(3800).cop4,
        );

        // Return the remaining 1 unit as DAMAGED -> must NOT enter sellable stock (RN03).
        await salesRepo.recordReturn(
          operationKey: 'ret-ca05-2',
          originalSaleId: saleRes.saleId,
          returnDate: '2026-12-05',
          returnType: ReturnType.refund,
          refundMethod: RefundMethod.cash,
          lines: [
            ReturnLineDraft(
              originalSaleItemId: saleItemId,
              quantityReturnedMilli: Quantity.fromUnits(1).milli,
              itemCondition: ReturnedItemCondition.damaged,
              refundLineCop4: const Money.fromPesos(6500).cop4,
            ),
          ],
          reason: 'Pasta rota',
        );

        product = (await inventoryRepo.watchProductSummaries().first).single;
        expect(product.currentStock, const Quantity.fromUnits(9));

        final updatedSales = await salesRepo.watchSalesForDate('2026-12-05').first;
        expect(updatedSales.single.status, SaleStatus.fullyReturned);
        expect(updatedSales.single.netTotal, Money.zero);
      },
    );
  });

  group('Atomic checkout, idempotency & historical cost snapshot (CA10 / RN01)', () {
    test(
      'keeps single sale/payment/stock effect on retry and freezes unit cost snapshot',
      () async {
        final prodId = await inventoryRepo.saveProduct(
          name: 'Resma carta',
          salePrice: const Money.fromPesos(19000),
          unitCost: const Money.fromPesos(14000),
          initialStockMilli: Quantity.fromUnits(5).milli,
        );

        final res1 = await salesRepo.recordSale(
          operationKey: 'sale-ca10-1',
          saleDate: '2026-12-05',
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Resma carta',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(19000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
          cashReceivedCop4: const Money.fromPesos(20000).cop4,
        );
        expect(res1.wasDuplicate, isFalse);
        expect(res1.changeGivenCop4, const Money.fromPesos(1000).cop4);

        // Retry with same operationKey after simulated power loss.
        final res2 = await salesRepo.recordSale(
          operationKey: 'sale-ca10-1',
          saleDate: '2026-12-05',
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Resma carta',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(19000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.cash,
          cashReceivedCop4: const Money.fromPesos(20000).cop4,
        );
        expect(res2.wasDuplicate, isTrue);

        final productAfterSale =
            (await inventoryRepo.watchProductSummaries().first).single;
        expect(productAfterSale.currentStock, const Quantity.fromUnits(4));

        final payments = await db.select(db.moneyMovements).get();
        expect(payments, hasLength(1));
        expect(payments.single.account, 'CASH_DRAWER');
        expect(payments.single.amountCop4, const Money.fromPesos(19000).cop4);

        // Later cost change must NOT retroactively alter sold line cost (RN01).
        await inventoryRepo.saveProduct(
          existingId: prodId,
          name: 'Resma carta',
          salePrice: const Money.fromPesos(21000),
          unitCost: const Money.fromPesos(16500),
        );

        final soldLines = await db.select(db.saleItems).get();
        expect(
          soldLines.single.unitCostSnapshotCop4,
          const Money.fromPesos(14000).cop4,
        );
      },
    );
  });

  group('Services and mixed cash/Nequi payments', () {
    test(
      'records variable-price service + product with mixed payment and change',
      () async {
        final serviceId = await salesRepo.saveService(
          name: 'Impresión a color',
          defaultPriceCop4: null,
          estimatedUnitCostCop4: const Money.fromPesos(300).cop4,
        );
        final prodId = await inventoryRepo.saveProduct(
          name: 'Carpeta legajadora',
          salePrice: const Money.fromPesos(2000),
          unitCost: const Money.fromPesos(1100),
          initialStockMilli: Quantity.fromUnits(10).milli,
        );

        final res = await salesRepo.recordSale(
          operationKey: 'sale-mixed-1',
          saleDate: '2026-12-05',
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Carpeta legajadora',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(2000).cop4,
            ),
            SaleLineDraft(
              lineType: SaleLineType.service,
              serviceId: serviceId,
              itemName: 'Impresión a color',
              quantityMilli: Quantity.fromUnits(5).milli,
              unitPriceCop4: const Money.fromPesos(1000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.mixed,
          cashPortionCop4: const Money.fromPesos(3000).cop4,
          nequiPortionCop4: const Money.fromPesos(4000).cop4,
          cashReceivedCop4: const Money.fromPesos(5000).cop4,
        );

        expect(res.grossTotalCop4, const Money.fromPesos(7000).cop4);
        expect(res.changeGivenCop4, const Money.fromPesos(2000).cop4);

        final summaries = await salesRepo.watchSalesForDate('2026-12-05').first;
        expect(summaries.single.cashCollected, const Money.fromPesos(3000));
        expect(summaries.single.nequiCollected, const Money.fromPesos(4000));
      },
    );
  });
}
