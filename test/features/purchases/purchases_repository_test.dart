import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/purchases/data/purchases_repository.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_cost_calculator.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';

Uint8List _buildOpeningExcel({
  required String name,
  required int qty,
  required int price,
  required int cost,
  required String presentation,
  required int unitsPerPresentation,
}) {
  final excel = Excel.createExcel();
  final sheetName = excel.getDefaultSheet() ?? 'Sheet1';
  final sheet = excel[sheetName];
  sheet.appendRow([
    TextCellValue('Producto'),
    TextCellValue('Cantidad'),
    TextCellValue('Precio'),
    TextCellValue('Costo'),
    TextCellValue('Presentacion'),
    TextCellValue('UnidadesPorPresentacion'),
  ]);
  sheet.appendRow([
    TextCellValue(name),
    IntCellValue(qty),
    IntCellValue(price),
    IntCellValue(cost),
    TextCellValue(presentation),
    IntCellValue(unitsPerPresentation),
  ]);
  return Uint8List.fromList(excel.encode()!);
}

void main() {
  late AppDatabase db;
  late InventoryRepository inventoryRepo;
  late PurchasesRepository purchasesRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    inventoryRepo = InventoryRepository(db);
    purchasesRepo = PurchasesRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Excel opening + box-to-unit purchase flow (CA04 / RN04 / RN08)', () {
    test(
      'adds 1 box of 12 units to 10 opening units reaching 22, and ignores duplicate retry',
      () async {
        final bytes = _buildOpeningExcel(
          name: 'Bolígrafo negro',
          qty: 10,
          price: 1500,
          cost: 700,
          presentation: 'Caja x12',
          unitsPerPresentation: 12,
        );

        final preview = await inventoryRepo.previewExcelOpeningImport(
          bytes: bytes,
          filename: 'apertura.xlsx',
          countDate: '2026-12-05',
        );
        await inventoryRepo.commitExcelOpeningImport(preview);

        final productsAfterOpen = await inventoryRepo.watchProductSummaries().first;
        final product = productsAfterOpen.single;
        final boxPres = product.presentations.single;
        expect(product.currentStock, const Quantity.fromUnits(10));

        // Purchase 1 box of 12 units for 8,400 COP -> 700 COP/unit, stock -> 22.
        final res1 = await purchasesRepo.recordPurchase(
          operationKey: 'purchase-ca04-1',
          purchaseDate: '2026-12-05',
          invoiceRef: 'FAC-101',
          lines: [
            PurchaseLineDraft(
              productId: product.product.id,
              productName: product.displayName,
              presentationId: boxPres.id,
              presentationName: boxPres.presentationName,
              presentationQtyMilli: Quantity.fromUnits(1).milli,
              unitsPerPresentationMilli: boxPres.unitsPerPresentationMilli,
              lineCostCop4: const Money.fromPesos(8400).cop4,
            ),
          ],
          paymentMethod: PurchasePaymentMethod.cash,
        );

        expect(res1.wasDuplicate, isFalse);
        expect(res1.totalBaseUnitsMilli, 12000);

        // Retry with same operationKey after simulated power interruption.
        final res2 = await purchasesRepo.recordPurchase(
          operationKey: 'purchase-ca04-1',
          purchaseDate: '2026-12-05',
          invoiceRef: 'FAC-101',
          lines: [
            PurchaseLineDraft(
              productId: product.product.id,
              productName: product.displayName,
              presentationId: boxPres.id,
              presentationName: boxPres.presentationName,
              presentationQtyMilli: Quantity.fromUnits(1).milli,
              unitsPerPresentationMilli: boxPres.unitsPerPresentationMilli,
              lineCostCop4: const Money.fromPesos(8400).cop4,
            ),
          ],
          paymentMethod: PurchasePaymentMethod.cash,
        );

        expect(res2.wasDuplicate, isTrue);

        final productsAfterPurchase =
            await inventoryRepo.watchProductSummaries().first;
        expect(productsAfterPurchase.single.currentStock, const Quantity.fromUnits(22));

        final movements = await inventoryRepo
            .watchMovementsForProduct(product.product.id)
            .first;
        expect(
          movements.where((m) => m.movementType == 'PURCHASE'),
          hasLength(1),
        );
        expect(
          movements
              .firstWhere((m) => m.movementType == 'PURCHASE')
              .referenceId,
          res1.purchaseId,
        );
      },
    );
  });

  group('Additional cost proration, weighted average & payment ledger (RN05 / RN06)', () {
    test(
      'prorates transport exactly, updates weighted average cost, and logs Nequi outflow',
      () async {
        final computed = PurchaseCostCalculator.allocateAndComputeLines(
          lines: const [
            PurchaseLineDraft(
              productId: 'p1',
              productName: 'Cuaderno',
              presentationQtyMilli: 10000, // 10 units
              unitsPerPresentationMilli: 1000,
              lineCostCop4: 300000000, // 30,000 COP
            ),
            PurchaseLineDraft(
              productId: 'p2',
              productName: 'Pegante',
              presentationQtyMilli: 10000, // 10 units
              unitsPerPresentationMilli: 1000,
              lineCostCop4: 100000000, // 10,000 COP
            ),
          ],
          additionalCostsCop4: const Money.fromPesos(4000).cop4,
          allocation: AdditionalCostAllocation.proratedToCost,
        );

        // 75% of 4,000 = 3,000; 25% of 4,000 = 1,000 -> exact sum 4,000.
        expect(computed[0].allocatedExtraCostCop4, const Money.fromPesos(3000).cop4);
        expect(computed[1].allocatedExtraCostCop4, const Money.fromPesos(1000).cop4);
        expect(computed[0].computedUnitCostCop4, const Money.fromPesos(3300).cop4);
        expect(computed[1].computedUnitCostCop4, const Money.fromPesos(1100).cop4);

        final prodId = await inventoryRepo.saveProduct(
          name: 'Resma carta',
          salePrice: const Money.fromPesos(19000),
          unitCost: const Money.fromPesos(14000),
          initialStockMilli: Quantity.fromUnits(2).milli,
        );

        // Buy 2 more units at 16,000 COP + Nequi -> weighted avg = (2*14000 + 2*16000)/4 = 15,000.
        final purchaseResult = await purchasesRepo.recordPurchase(
          operationKey: 'purchase-nequi-1',
          purchaseDate: '2026-12-05',
          lines: [
            PurchaseLineDraft(
              productId: prodId,
              productName: 'Resma carta',
              presentationQtyMilli: Quantity.fromUnits(2).milli,
              unitsPerPresentationMilli: Quantity.scale,
              lineCostCop4: const Money.fromPesos(32000).cop4,
            ),
          ],
          paymentMethod: PurchasePaymentMethod.nequi,
        );

        final updated = (await inventoryRepo.watchProductSummaries().first).single;
        expect(updated.currentStock, const Quantity.fromUnits(4));
        expect(updated.unitCost, const Money.fromPesos(15000));

        final outflows = await db.select(db.moneyMovements).get();
        expect(outflows, hasLength(1));
        expect(outflows.single.account, 'NEQUI_PERSONAL');
        expect(outflows.single.direction, 'OUT');
        expect(outflows.single.category, 'PURCHASE_PAYMENT');
        expect(outflows.single.referenceId, purchaseResult.purchaseId);
      },
    );
  });

  group('Suppliers and budget shopping list', () {
    test(
      'manages suppliers, suggests low-stock items, and marks planned items purchased',
      () async {
        final supplierId = await purchasesRepo.saveSupplier(
          name: 'Papelera Andina',
          productLine: 'Papel y cartulinas',
          contactName: 'Ana Ríos',
        );

        final prodId = await inventoryRepo.saveProduct(
          name: 'Cartulina iris',
          salePrice: const Money.fromPesos(1000),
          unitCost: const Money.fromPesos(600),
          minStockMilli: Quantity.fromUnits(10).milli,
          initialStockMilli: Quantity.fromUnits(4).milli,
        );

        final suggested = await purchasesRepo.suggestLowStockItems();
        expect(suggested, 1);

        // Calling again must not duplicate the already-planned item.
        expect(await purchasesRepo.suggestLowStockItems(), 0);

        final planned = await purchasesRepo.watchPlannedShoppingList().first;
        expect(planned, hasLength(1));
        expect(planned.single.plannedQty, const Quantity.fromUnits(6));
        expect(planned.single.estimatedCost, const Money.fromPesos(3600));

        await purchasesRepo.recordPurchase(
          operationKey: 'purchase-from-list-1',
          supplierId: supplierId,
          purchaseDate: '2026-12-05',
          lines: [
            PurchaseLineDraft(
              productId: prodId,
              productName: 'Cartulina iris',
              presentationQtyMilli: planned.single.item.plannedQtyMilli,
              unitsPerPresentationMilli: Quantity.scale,
              lineCostCop4: const Money.fromPesos(3600).cop4,
            ),
          ],
          paymentMethod: PurchasePaymentMethod.cash,
          shoppingListItemIds: [planned.single.item.id],
        );

        final plannedAfter = await purchasesRepo.watchPlannedShoppingList().first;
        expect(plannedAfter, isEmpty);

        final suppliers = await purchasesRepo.watchSupplierSummaries().first;
        expect(suppliers.single.purchaseCount, 1);
        expect(suppliers.single.lastPurchaseDate, '2026-12-05');

        await purchasesRepo.deactivateSupplier(supplierId);
        expect(await purchasesRepo.watchSupplierSummaries().first, isEmpty);
      },
    );
  });
}
