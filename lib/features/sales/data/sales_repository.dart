import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/utils/stream_combinators.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_calculator.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:uuid/uuid.dart';

/// Persists counter sales, store services, returns and exchanges atomically (RN01, RN03, CA05, CA10).
class SalesRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  SalesRepository(this._db);

  /// Streams active store services ordered alphabetically.
  Stream<List<ServiceDefinition>> watchActiveServices() {
    return (_db.select(_db.serviceDefinitions)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  /// Creates or updates a store service definition.
  Future<String> saveService({
    String? existingId,
    required String name,
    int? defaultPriceCop4,
    int? estimatedUnitCostCop4,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Service name cannot be empty.');
    }
    if (defaultPriceCop4 != null && defaultPriceCop4 < 0) {
      throw ArgumentError.value(
        defaultPriceCop4,
        'defaultPriceCop4',
        'Default price cannot be negative.',
      );
    }
    if (estimatedUnitCostCop4 != null && estimatedUnitCostCop4 < 0) {
      throw ArgumentError.value(
        estimatedUnitCostCop4,
        'estimatedUnitCostCop4',
        'Estimated unit cost cannot be negative.',
      );
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    return _db.transaction(() async {
      final allServices = await _db.select(_db.serviceDefinitions).get();
      for (final other in allServices) {
        if (other.id != existingId &&
            other.isActive &&
            other.name.trim().toLowerCase() == trimmed.toLowerCase()) {
          throw StateError('Ya existe un servicio activo con ese nombre.');
        }
      }

      if (existingId == null) {
        final id = _uuid.v7();
        await _db
            .into(_db.serviceDefinitions)
            .insert(
              ServiceDefinitionsCompanion.insert(
                id: id,
                name: trimmed,
                defaultPriceCop4: Value(defaultPriceCop4),
                estimatedUnitCostCop4: Value(estimatedUnitCostCop4),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
        return id;
      } else {
        await (_db.update(
          _db.serviceDefinitions,
        )..where((t) => t.id.equals(existingId))).write(
          ServiceDefinitionsCompanion(
            name: Value(trimmed),
            defaultPriceCop4: Value(defaultPriceCop4),
            estimatedUnitCostCop4: Value(estimatedUnitCostCop4),
            updatedAt: Value(nowIso),
          ),
        );
        return existingId;
      }
    });
  }

  /// Soft-deletes a service definition while preserving historical sale snapshots.
  Future<void> deactivateService(String serviceId) async {
    await (_db.update(
      _db.serviceDefinitions,
    )..where((t) => t.id.equals(serviceId))).write(
      ServiceDefinitionsCompanion(
        isActive: const Value(false),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Streams confirmed sales for a specific [saleDate] (YYYY-MM-DD), newest first.
  Stream<List<SaleSummary>> watchSalesForDate(String saleDate) {
    final salesStream =
        (_db.select(_db.sales)
              ..where((t) => t.saleDate.equals(saleDate))
              ..orderBy([
                (t) => OrderingTerm.desc(t.saleTimestamp),
                (t) => OrderingTerm.desc(t.createdAt),
              ]))
            .watch();

    return _enrichSalesStream(salesStream);
  }

  /// Streams the most recent confirmed sales (used to verify recovery after power outages).
  Stream<List<SaleSummary>> watchRecentSales({int limit = 25}) {
    final salesStream =
        (_db.select(_db.sales)
              ..orderBy([
                (t) => OrderingTerm.desc(t.saleTimestamp),
                (t) => OrderingTerm.desc(t.createdAt),
              ])
              ..limit(limit))
            .watch();

    return _enrichSalesStream(salesStream);
  }

  Stream<List<SaleSummary>> _enrichSalesStream(Stream<List<Sale>> salesStream) {
    final itemsStream = _db.select(_db.saleItems).watch();
    final returnsStream = _db.select(_db.saleReturns).watch();
    final returnItemsStream = _db.select(_db.saleReturnItems).watch();
    final moneyStream = (_db.select(_db.moneyMovements)
          ..where(
            (t) =>
                t.referenceType.equals('SALE') |
                t.referenceType.equals('RETURN'),
          ))
        .watch();

    final salesAndReturns = combineLatest4<
      List<Sale>,
      List<SaleItem>,
      List<SaleReturn>,
      List<SaleReturnItem>,
      ({
        List<Sale> sales,
        List<SaleItem> items,
        List<SaleReturn> returns,
        List<SaleReturnItem> returnItems,
      })
    >(
      salesStream,
      itemsStream,
      returnsStream,
      returnItemsStream,
      (sales, items, returns, returnItems) => (
        sales: sales,
        items: items,
        returns: returns,
        returnItems: returnItems,
      ),
    );

    return combineLatest2(salesAndReturns, moneyStream, (bundle, movements) {
      final itemsBySale = <String, List<SaleItem>>{};
      for (final item in bundle.items) {
        itemsBySale.putIfAbsent(item.saleId, () => []).add(item);
      }

      final returnItemsByReturn = <String, List<SaleReturnItem>>{};
      final returnedQtyBySaleItem = <String, int>{};
      for (final ri in bundle.returnItems) {
        returnItemsByReturn.putIfAbsent(ri.saleReturnId, () => []).add(ri);
        returnedQtyBySaleItem[ri.originalSaleItemId] =
            (returnedQtyBySaleItem[ri.originalSaleItemId] ?? 0) +
            ri.quantityReturnedMilli;
      }

      final returnsBySale = <String, List<SaleReturnSummary>>{};
      final saleIdByReturnId = <String, String>{};
      for (final ret in bundle.returns) {
        saleIdByReturnId[ret.id] = ret.originalSaleId;
        returnsBySale
            .putIfAbsent(ret.originalSaleId, () => [])
            .add(
              SaleReturnSummary(
                header: ret,
                items: returnItemsByReturn[ret.id] ?? const [],
              ),
            );
      }

      final cashNetBySale = <String, int>{};
      final nequiNetBySale = <String, int>{};
      for (final mov in movements) {
        final refId = mov.referenceId;
        if (refId == null) continue;
        final saleId = mov.referenceType == 'SALE'
            ? refId
            : saleIdByReturnId[refId];
        if (saleId == null) continue;

        final signedAmount = mov.direction == 'IN'
            ? mov.amountCop4
            : -mov.amountCop4;
        if (mov.account == 'CASH_DRAWER') {
          cashNetBySale[saleId] = (cashNetBySale[saleId] ?? 0) + signedAmount;
        } else if (mov.account == 'NEQUI_PERSONAL') {
          nequiNetBySale[saleId] = (nequiNetBySale[saleId] ?? 0) + signedAmount;
        }
      }

      return bundle.sales.map((sale) {
        final items = itemsBySale[sale.id] ?? const [];
        final returns = returnsBySale[sale.id] ?? const [];
        final netUnitsByItemId = <String, int>{};
        var hasPendingCost = false;

        for (final item in items) {
          final returnedMilli = returnedQtyBySaleItem[item.id] ?? 0;
          netUnitsByItemId[item.id] = item.quantityMilli - returnedMilli;
          if (item.costStatus == SaleItemCostStatus.pending.dbValue) {
            hasPendingCost = true;
          }
        }

        final description = switch (items.length) {
          0 => 'Venta sin detalle',
          1 => items.first.itemNameSnapshot,
          2 => '${items[0].itemNameSnapshot}, ${items[1].itemNameSnapshot}',
          _ => '${items.first.itemNameSnapshot} y ${items.length - 1} más',
        };

        return SaleSummary(
          sale: sale,
          items: items,
          returns: returns,
          descriptionText: description,
          cashCollectedCop4: cashNetBySale[sale.id] ?? 0,
          nequiCollectedCop4: nequiNetBySale[sale.id] ?? 0,
          netUnitsByItemId: netUnitsByItemId,
          hasPendingCost: hasPendingCost,
        );
      }).toList();
    });
  }

  /// Atomically and idempotently records a counter sale, stock deduction and payment (CA10).
  Future<RecordSaleResult> recordSale({
    required String operationKey,
    required String saleDate,
    required List<SaleLineDraft> lines,
    required SalePaymentMethod paymentMethod,
    int? cashReceivedCop4,
    int? cashPortionCop4,
    int? nequiPortionCop4,
    SaleClosureInclusion closureInclusion =
        SaleClosureInclusion.includedInDeclared,
    String? notes,
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    if (lines.isEmpty) {
      throw ArgumentError('At least one sale item is required.');
    }

    return _db.transaction(() async {
      final existing =
          await (_db.select(_db.sales)
                ..where((t) => t.operationKey.equals(operationKey)))
              .getSingleOrNull();

      if (existing != null) {
        return RecordSaleResult(
          saleId: existing.id,
          receiptNumber: existing.receiptNumber,
          operationKey: existing.operationKey,
          wasDuplicate: true,
          grossTotalCop4: existing.grossTotalCop4,
          cashReceivedCop4: existing.cashReceivedCop4,
          changeGivenCop4: existing.changeGivenCop4,
        );
      }

      var grossTotalCop4 = 0;
      final lineSubtotals = <int>[];
      for (final line in lines) {
        if (line.lineType == SaleLineType.product &&
            (line.productId == null || line.productId!.isEmpty)) {
          throw ArgumentError('Product line must reference a productId.');
        }
        final subtotal = SaleCalculator.computeLineSubtotalCop4(
          quantityMilli: line.quantityMilli,
          unitPriceCop4: line.unitPriceCop4,
        );
        lineSubtotals.add(subtotal);
        grossTotalCop4 += subtotal;
      }

      int cashDueCop4;
      int nequiDueCop4;
      int? effectiveCashReceivedCop4;
      var changeGivenCop4 = 0;

      switch (paymentMethod) {
        case SalePaymentMethod.cash:
          cashDueCop4 = grossTotalCop4;
          nequiDueCop4 = 0;
          effectiveCashReceivedCop4 = cashReceivedCop4 ?? cashDueCop4;
          changeGivenCop4 = SaleCalculator.computeChangeCop4(
            cashDueCop4: cashDueCop4,
            cashReceivedCop4: effectiveCashReceivedCop4,
          );
        case SalePaymentMethod.nequi:
          cashDueCop4 = 0;
          nequiDueCop4 = grossTotalCop4;
          effectiveCashReceivedCop4 = null;
          changeGivenCop4 = 0;
        case SalePaymentMethod.mixed:
          cashDueCop4 = cashPortionCop4 ?? 0;
          nequiDueCop4 = nequiPortionCop4 ?? 0;
          if (cashDueCop4 < 0 ||
              nequiDueCop4 < 0 ||
              (cashDueCop4 + nequiDueCop4) != grossTotalCop4) {
            throw ArgumentError(
              'La suma de efectivo y Nequi debe ser igual al total de la venta.',
            );
          }
          if (cashDueCop4 > 0) {
            effectiveCashReceivedCop4 = cashReceivedCop4 ?? cashDueCop4;
            changeGivenCop4 = SaleCalculator.computeChangeCop4(
              cashDueCop4: cashDueCop4,
              cashReceivedCop4: effectiveCashReceivedCop4,
            );
          }
      }

      final countResult = await _db
          .customSelect('SELECT COUNT(*) AS c FROM sales')
          .getSingle();
      var seq = countResult.read<int>('c') + 1;
      var receiptNumber = 'V-${seq.toString().padLeft(4, '0')}';
      while ((await (_db.select(_db.sales)
                ..where((t) => t.receiptNumber.equals(receiptNumber)))
              .getSingleOrNull()) !=
          null) {
        seq++;
        receiptNumber = 'V-${seq.toString().padLeft(4, '0')}';
      }

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final nowTimestamp = now.toIso8601String();
      final saleId = _uuid.v7();

      await _db
          .into(_db.sales)
          .insert(
            SalesCompanion.insert(
              id: saleId,
              operationKey: operationKey,
              receiptNumber: receiptNumber,
              saleDate: saleDate,
              saleTimestamp: nowTimestamp,
              status: Value(SaleStatus.confirmed.dbValue),
              grossTotalCop4: grossTotalCop4,
              netTotalCop4: grossTotalCop4,
              paymentMethod: paymentMethod.dbValue,
              cashReceivedCop4: Value(effectiveCashReceivedCop4),
              changeGivenCop4: Value(changeGivenCop4),
              closureInclusion: Value(closureInclusion.dbValue),
              notes: Value(_emptyToNull(notes)),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );

      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        final subtotalCop4 = lineSubtotals[i];
        int? unitCostSnapshotCop4;
        SaleItemCostStatus costStatus;

        if (line.lineType == SaleLineType.product) {
          final product = await (_db.select(
            _db.products,
          )..where((t) => t.id.equals(line.productId!))).getSingle();

          unitCostSnapshotCop4 = product.currentUnitCostCop4;
          costStatus = unitCostSnapshotCop4 != null
              ? SaleItemCostStatus.confirmed
              : SaleItemCostStatus.pending;

          final newStockMilli = product.currentStockMilli - line.quantityMilli;
          await (_db.update(
            _db.products,
          )..where((t) => t.id.equals(product.id))).write(
            ProductsCompanion(
              currentStockMilli: Value(newStockMilli),
              updatedAt: Value(nowIso),
            ),
          );

          await _db
              .into(_db.inventoryMovements)
              .insert(
                InventoryMovementsCompanion.insert(
                  id: _uuid.v7(),
                  productId: product.id,
                  movementDate: saleDate,
                  movementType: StockMovementType.sale.dbValue,
                  quantityDeltaMilli: -line.quantityMilli,
                  unitCostCop4: Value(unitCostSnapshotCop4),
                  referenceType: const Value('SALE'),
                  referenceId: Value(saleId),
                  reason: Value('Venta $receiptNumber'),
                  createdAt: nowIso,
                ),
              );
        } else {
          final service = line.serviceId == null
              ? null
              : await (_db.select(_db.serviceDefinitions)
                      ..where((t) => t.id.equals(line.serviceId!)))
                    .getSingleOrNull();
          unitCostSnapshotCop4 = service?.estimatedUnitCostCop4;
          costStatus = unitCostSnapshotCop4 != null
              ? SaleItemCostStatus.estimated
              : SaleItemCostStatus.pending;
        }

        await _db
            .into(_db.saleItems)
            .insert(
              SaleItemsCompanion.insert(
                id: _uuid.v7(),
                saleId: saleId,
                lineType: line.lineType.dbValue,
                productId: Value(line.productId),
                serviceId: Value(line.serviceId),
                itemNameSnapshot: line.itemName.trim(),
                quantityMilli: line.quantityMilli,
                unitPriceCop4: line.unitPriceCop4,
                lineSubtotalCop4: subtotalCop4,
                unitCostSnapshotCop4: Value(unitCostSnapshotCop4),
                costStatus: costStatus.dbValue,
                createdAt: nowIso,
              ),
            );
      }

      Future<void> insertPaymentInflow({
        required String suffix,
        required String account,
        required int amountCop4,
      }) async {
        if (amountCop4 <= 0) return;
        await _db
            .into(_db.moneyMovements)
            .insert(
              MoneyMovementsCompanion.insert(
                id: _uuid.v7(),
                operationKey: '$operationKey-$suffix',
                movementDate: saleDate,
                movementTimestamp: nowTimestamp,
                account: account,
                direction: 'IN',
                category: 'SALE_PAYMENT',
                amountCop4: amountCop4,
                referenceType: const Value('SALE'),
                referenceId: Value(saleId),
                notes: Value('Cobro venta $receiptNumber'),
                createdAt: nowIso,
              ),
            );
      }

      await insertPaymentInflow(
        suffix: 'cash',
        account: 'CASH_DRAWER',
        amountCop4: cashDueCop4,
      );
      await insertPaymentInflow(
        suffix: 'nequi',
        account: 'NEQUI_PERSONAL',
        amountCop4: nequiDueCop4,
      );

      return RecordSaleResult(
        saleId: saleId,
        receiptNumber: receiptNumber,
        operationKey: operationKey,
        wasDuplicate: false,
        grossTotalCop4: grossTotalCop4,
        cashReceivedCop4: effectiveCashReceivedCop4,
        changeGivenCop4: changeGivenCop4,
      );
    });
  }

  /// Atomically and idempotently records a return or exchange (RN03 / CA05).
  Future<RecordReturnResult> recordReturn({
    required String operationKey,
    required String originalSaleId,
    required String returnDate,
    required ReturnType returnType,
    required RefundMethod refundMethod,
    required List<ReturnLineDraft> lines,
    required String reason,
    String? replacementSaleId,
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty) {
      throw ArgumentError.value(
        reason,
        'reason',
        'A reason is required for returns and exchanges.',
      );
    }
    if (lines.isEmpty) {
      throw ArgumentError('At least one return line is required.');
    }

    return _db.transaction(() async {
      final existingReturn =
          await (_db.select(_db.saleReturns)
                ..where((t) => t.operationKey.equals(operationKey)))
              .getSingleOrNull();

      final sale = await (_db.select(
        _db.sales,
      )..where((t) => t.id.equals(originalSaleId))).getSingle();

      if (existingReturn != null) {
        return RecordReturnResult(
          returnId: existingReturn.id,
          operationKey: existingReturn.operationKey,
          wasDuplicate: true,
          refundAmountCop4: existingReturn.refundAmountCop4,
          newSaleNetTotalCop4: sale.netTotalCop4,
        );
      }

      final saleItems = await (_db.select(
        _db.saleItems,
      )..where((t) => t.saleId.equals(originalSaleId))).get();
      final itemById = {for (final i in saleItems) i.id: i};

      final priorReturnItems = await (_db.select(
        _db.saleReturnItems,
      )..where((t) => t.originalSaleItemId.isIn(itemById.keys))).get();

      final returnedSoFarByItem = <String, int>{};
      for (final pri in priorReturnItems) {
        returnedSoFarByItem[pri.originalSaleItemId] =
            (returnedSoFarByItem[pri.originalSaleItemId] ?? 0) +
            pri.quantityReturnedMilli;
      }

      var totalRefundCop4 = 0;
      for (final line in lines) {
        final origItem = itemById[line.originalSaleItemId];
        if (origItem == null) {
          throw ArgumentError(
            'La línea ${line.originalSaleItemId} no pertenece a esta venta.',
          );
        }
        if (line.quantityReturnedMilli <= 0) {
          throw ArgumentError('La cantidad devuelta debe ser mayor a cero.');
        }
        final alreadyReturned = returnedSoFarByItem[origItem.id] ?? 0;
        if (alreadyReturned + line.quantityReturnedMilli >
            origItem.quantityMilli) {
          throw StateError(
            'La cantidad devuelta supera la cantidad disponible en la venta original.',
          );
        }
        if (line.refundLineCop4 < 0) {
          throw ArgumentError('El monto de reembolso no puede ser negativo.');
        }
        returnedSoFarByItem[origItem.id] =
            alreadyReturned + line.quantityReturnedMilli;
        totalRefundCop4 += line.refundLineCop4;
      }

      final newReturnedTotalCop4 = sale.returnedTotalCop4 + totalRefundCop4;
      if (newReturnedTotalCop4 > sale.grossTotalCop4) {
        throw StateError(
          'El total devuelto supera el importe bruto de la venta original.',
        );
      }

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final nowTimestamp = now.toIso8601String();
      final returnId = _uuid.v7();

      await _db
          .into(_db.saleReturns)
          .insert(
            SaleReturnsCompanion.insert(
              id: returnId,
              operationKey: operationKey,
              originalSaleId: originalSaleId,
              returnDate: returnDate,
              returnType: returnType.dbValue,
              refundMethod: refundMethod.dbValue,
              refundAmountCop4: totalRefundCop4,
              replacementSaleId: Value(replacementSaleId),
              reason: cleanReason,
              createdAt: nowIso,
            ),
          );

      for (final line in lines) {
        final origItem = itemById[line.originalSaleItemId]!;

        await _db
            .into(_db.saleReturnItems)
            .insert(
              SaleReturnItemsCompanion.insert(
                id: _uuid.v7(),
                saleReturnId: returnId,
                originalSaleItemId: origItem.id,
                quantityReturnedMilli: line.quantityReturnedMilli,
                itemCondition: line.itemCondition.dbValue,
                refundLineCop4: line.refundLineCop4,
                reversedUnitCostCop4: Value(origItem.unitCostSnapshotCop4),
              ),
            );

        // Only resellable products re-enter sellable stock (RN03).
        if (origItem.lineType == SaleLineType.product.dbValue &&
            origItem.productId != null &&
            line.itemCondition == ReturnedItemCondition.resellable) {
          final product = await (_db.select(
            _db.products,
          )..where((t) => t.id.equals(origItem.productId!))).getSingle();

          await (_db.update(
            _db.products,
          )..where((t) => t.id.equals(product.id))).write(
            ProductsCompanion(
              currentStockMilli: Value(
                product.currentStockMilli + line.quantityReturnedMilli,
              ),
              updatedAt: Value(nowIso),
            ),
          );

          await _db
              .into(_db.inventoryMovements)
              .insert(
                InventoryMovementsCompanion.insert(
                  id: _uuid.v7(),
                  productId: product.id,
                  movementDate: returnDate,
                  movementType: StockMovementType.saleReturnResellable.dbValue,
                  quantityDeltaMilli: line.quantityReturnedMilli,
                  unitCostCop4: Value(origItem.unitCostSnapshotCop4),
                  referenceType: const Value('RETURN'),
                  referenceId: Value(returnId),
                  reason: Value('Devolución ${sale.receiptNumber}: $cleanReason'),
                  createdAt: nowIso,
                ),
              );
        }
      }

      final allItemsFullyReturned = saleItems.every(
        (item) => (returnedSoFarByItem[item.id] ?? 0) >= item.quantityMilli,
      );
      final updatedStatus = allItemsFullyReturned
          ? SaleStatus.fullyReturned
          : SaleStatus.partiallyReturned;
      final newNetTotalCop4 = sale.grossTotalCop4 - newReturnedTotalCop4;

      await (_db.update(
        _db.sales,
      )..where((t) => t.id.equals(originalSaleId))).write(
        SalesCompanion(
          returnedTotalCop4: Value(newReturnedTotalCop4),
          netTotalCop4: Value(newNetTotalCop4),
          status: Value(updatedStatus.dbValue),
          updatedAt: Value(nowIso),
        ),
      );

      if (totalRefundCop4 > 0 &&
          (refundMethod == RefundMethod.cash ||
              refundMethod == RefundMethod.nequi)) {
        final account = refundMethod == RefundMethod.cash
            ? 'CASH_DRAWER'
            : 'NEQUI_PERSONAL';
        await _db
            .into(_db.moneyMovements)
            .insert(
              MoneyMovementsCompanion.insert(
                id: _uuid.v7(),
                operationKey: '$operationKey-refund',
                movementDate: returnDate,
                movementTimestamp: nowTimestamp,
                account: account,
                direction: 'OUT',
                category: 'SALE_REFUND',
                amountCop4: totalRefundCop4,
                referenceType: const Value('RETURN'),
                referenceId: Value(returnId),
                notes: Value('Reembolso ${sale.receiptNumber}: $cleanReason'),
                createdAt: nowIso,
              ),
            );
      }

      return RecordReturnResult(
        returnId: returnId,
        operationKey: operationKey,
        wasDuplicate: false,
        refundAmountCop4: totalRefundCop4,
        newSaleNetTotalCop4: newNetTotalCop4,
      );
    });
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
