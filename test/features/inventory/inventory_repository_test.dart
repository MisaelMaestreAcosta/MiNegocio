import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

Uint8List _buildTestExcel({
  required String name,
  required int qty,
  required int price,
  int? cost,
  String? presentation,
  int? unitsPerPresentation,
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
    cost == null ? TextCellValue('') : IntCellValue(cost),
    TextCellValue(presentation ?? ''),
    unitsPerPresentation == null
        ? TextCellValue('')
        : IntCellValue(unitsPerPresentation),
  ]);
  return Uint8List.fromList(excel.encode()!);
}

void main() {
  late AppDatabase db;
  late InventoryRepository repository;

  setUp(() {
    db = AppDatabase.inMemory();
    repository = InventoryRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Catalog profitability and queries (CA01)', () {
    test(
      'reports unit loss and -20% margin, and marks missing cost as pending without altering stock',
      () async {
        final productId = await repository.saveProduct(
          name: 'Borrador escolar',
          salePrice: const Money.fromPesos(1000),
          unitCost: const Money.fromPesos(1200),
          initialStockMilli: Quantity.fromUnits(5).milli,
        );

        var items = await repository.watchProductSummaries().first;
        expect(items, hasLength(1));
        final firstEval = items.single.profitability;
        expect(firstEval.isLoss, isTrue);
        expect(firstEval.unitProfit, const Money.fromPesos(-200));
        expect(firstEval.grossMarginPercent, -20.0);
        expect(items.single.currentStock, const Quantity.fromUnits(5));

        // Remove cost -> margin becomes pending; stock remains intact.
        await repository.saveProduct(
          existingId: productId,
          name: 'Borrador escolar',
          salePrice: const Money.fromPesos(1000),
          unitCost: null,
        );

        items = await repository.watchProductSummaries().first;
        expect(items.single.profitability.isCostPending, isTrue);
        expect(items.single.profitability.grossMarginBps, isNull);
        expect(items.single.currentStock, const Quantity.fromUnits(5));
      },
    );
  });

  group('Idempotent Excel opening import and presentations (CA04)', () {
    test(
      'imports 10 units and presentation once, ignoring duplicate batch resend',
      () async {
        final bytes = _buildTestExcel(
          name: 'Cuaderno cuadriculado',
          qty: 10,
          price: 6500,
          cost: 3800,
          presentation: 'Caja x12',
          unitsPerPresentation: 12,
        );

        final preview1 = await repository.previewExcelOpeningImport(
          bytes: bytes,
          filename: 'conteo_inicial.xlsx',
          countDate: '2026-12-05',
        );
        expect(preview1.validRows, hasLength(1));
        expect(preview1.isAlreadyImported, isFalse);

        final result1 = await repository.commitExcelOpeningImport(preview1);
        expect(result1.wasDuplicateBatch, isFalse);
        expect(result1.importedCount, 1);

        // Resending the exact same batch must be idempotent (CA04).
        final preview2 = await repository.previewExcelOpeningImport(
          bytes: bytes,
          filename: 'conteo_inicial.xlsx',
          countDate: '2026-12-05',
        );
        expect(preview2.isAlreadyImported, isTrue);

        final result2 = await repository.commitExcelOpeningImport(preview2);
        expect(result2.wasDuplicateBatch, isTrue);
        expect(result2.importedCount, 0);

        final products = await repository.watchProductSummaries().first;
        expect(products, hasLength(1));
        expect(products.single.currentStock, const Quantity.fromUnits(10));
        expect(products.single.presentations, hasLength(1));
        expect(
          products.single.presentations.single.unitsPerPresentationMilli,
          12000,
        );

        final movements = await repository
            .watchMovementsForProduct(products.single.product.id)
            .first;
        expect(movements, hasLength(1));
        expect(movements.single.movementType, 'OPENING');
        expect(movements.single.quantityDeltaMilli, 10000);
      },
    );
  });

  group('Stock adjustments and soft-delete traceability (RN04)', () {
    test(
      'records damage adjustment with reason and preserves soft-deleted history',
      () async {
        final productId = await repository.saveProduct(
          name: 'Cartulina blanca',
          salePrice: const Money.fromPesos(1000),
          unitCost: const Money.fromPesos(600),
          initialStockMilli: Quantity.fromUnits(10).milli,
        );

        await expectLater(
          () => repository.recordStockAdjustment(
            productId: productId,
            type: StockMovementType.damage,
            quantityDeltaMilli: Quantity.fromUnits(-2).milli,
            reason: '   ',
          ),
          throwsArgumentError,
        );

        await repository.recordStockAdjustment(
          productId: productId,
          type: StockMovementType.damage,
          quantityDeltaMilli: Quantity.fromUnits(-2).milli,
          reason: 'Esquina doblada en exhibición',
        );

        final activeBefore = await repository.watchProductSummaries().first;
        expect(activeBefore.single.currentStock, const Quantity.fromUnits(8));

        final movements = await repository
            .watchMovementsForProduct(productId)
            .first;
        expect(movements, hasLength(2));
        expect(
          movements.any(
            (m) => m.movementType == 'DAMAGE' && m.quantityDeltaMilli == -2000,
          ),
          isTrue,
        );

        await repository.deactivateProduct(productId);
        final activeAfter = await repository.watchProductSummaries().first;
        expect(activeAfter, isEmpty);

        // Historical movements remain accessible for auditing.
        final movementsAfter = await repository
            .watchMovementsForProduct(productId)
            .first;
        expect(movementsAfter, hasLength(2));
      },
    );
  });
}
