import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/utils/stream_combinators.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_cost_calculator.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';
import 'package:uuid/uuid.dart';

/// Persists suppliers, merchandise purchases, unit conversions and shopping list plans.
class PurchasesRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  PurchasesRepository(this._db);

  /// Streams active suppliers enriched with their latest purchase date and count.
  Stream<List<SupplierSummary>> watchSupplierSummaries() {
    final suppliersStream = (_db.select(_db.suppliers)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();

    final purchasesStream = (_db.select(
      _db.purchases,
    )..orderBy([(t) => OrderingTerm.desc(t.purchaseDate)])).watch();

    return combineLatest2<List<Supplier>, List<Purchase>, List<SupplierSummary>>(
      suppliersStream,
      purchasesStream,
      (suppliers, purchases) {
        final countBySupplier = <String, int>{};
        final latestDateBySupplier = <String, String>{};
        for (final purchase in purchases) {
          final sid = purchase.supplierId;
          if (sid == null) continue;
          countBySupplier[sid] = (countBySupplier[sid] ?? 0) + 1;
          final prev = latestDateBySupplier[sid];
          if (prev == null || purchase.purchaseDate.compareTo(prev) > 0) {
            latestDateBySupplier[sid] = purchase.purchaseDate;
          }
        }

        return suppliers
            .map(
              (s) => SupplierSummary(
                supplier: s,
                lastPurchaseDate: latestDateBySupplier[s.id],
                purchaseCount: countBySupplier[s.id] ?? 0,
              ),
            )
            .toList();
      },
    );
  }

  /// Creates or updates a supplier while enforcing case-insensitive uniqueness.
  Future<String> saveSupplier({
    String? existingId,
    required String name,
    String? productLine,
    String? contactName,
    String? phone,
    String? notes,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Supplier name cannot be empty.');
    }

    final cleanLine = _emptyToNull(productLine);
    final cleanContact = _emptyToNull(contactName);
    final cleanPhone = _emptyToNull(phone);
    final cleanNotes = _emptyToNull(notes);
    final nowIso = DateTime.now().toUtc().toIso8601String();

    return _db.transaction(() async {
      final allSuppliers = await _db.select(_db.suppliers).get();
      for (final other in allSuppliers) {
        if (other.id != existingId &&
            other.isActive &&
            other.name.trim().toLowerCase() == trimmedName.toLowerCase()) {
          throw StateError('Ya existe un proveedor activo con ese nombre.');
        }
      }

      if (existingId == null) {
        final id = _uuid.v7();
        await _db
            .into(_db.suppliers)
            .insert(
              SuppliersCompanion.insert(
                id: id,
                name: trimmedName,
                productLine: Value(cleanLine),
                contactName: Value(cleanContact),
                phone: Value(cleanPhone),
                notes: Value(cleanNotes),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
        return id;
      } else {
        await (_db.update(
          _db.suppliers,
        )..where((t) => t.id.equals(existingId))).write(
          SuppliersCompanion(
            name: Value(trimmedName),
            productLine: Value(cleanLine),
            contactName: Value(cleanContact),
            phone: Value(cleanPhone),
            notes: Value(cleanNotes),
            updatedAt: Value(nowIso),
          ),
        );
        return existingId;
      }
    });
  }

  /// Soft-deletes a supplier while keeping all historical purchases intact.
  Future<void> deactivateSupplier(String supplierId) async {
    await (_db.update(
      _db.suppliers,
    )..where((t) => t.id.equals(supplierId))).write(
      SuppliersCompanion(
        isActive: const Value(false),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Streams recorded purchases ordered most recent first with supplier and item summaries.
  Stream<List<PurchaseSummary>> watchPurchaseSummaries() {
    final purchasesStream = (_db.select(_db.purchases)
          ..orderBy([
            (t) => OrderingTerm.desc(t.purchaseDate),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch();
    final itemsStream = _db.select(_db.purchaseItems).watch();
    final suppliersStream = _db.select(_db.suppliers).watch();
    final productsStream = _db.select(_db.products).watch();

    return combineLatest4<
      List<Purchase>,
      List<PurchaseItem>,
      List<Supplier>,
      List<Product>,
      List<PurchaseSummary>
    >(purchasesStream, itemsStream, suppliersStream, productsStream, (
      purchases,
      items,
      suppliers,
      products,
    ) {
      final supplierNames = {for (final s in suppliers) s.id: s.name};
      final productById = {for (final p in products) p.id: p};
      final itemsByPurchase = <String, List<PurchaseItem>>{};
      for (final item in items) {
        itemsByPurchase.putIfAbsent(item.purchaseId, () => []).add(item);
      }

      return purchases.map((purchase) {
        final rawItems = itemsByPurchase[purchase.id] ?? const [];
        final enrichedItems = rawItems.map((item) {
          final product = productById[item.productId];
          final displayName = product == null
              ? 'Producto'
              : (product.variantLabel == null || product.variantLabel!.isEmpty
                    ? product.name
                    : '${product.name} · ${product.variantLabel}');
          return PurchaseItemWithProduct(
            item: item,
            productName: displayName,
            baseUnit: product?.baseUnit ?? 'unidad',
          );
        }).toList();

        final totalUnitsMilli = rawItems.fold<int>(
          0,
          (sum, item) => sum + item.totalBaseUnitsMilli,
        );

        final summaryText = switch (enrichedItems.length) {
          0 => 'Sin detalle',
          1 => enrichedItems.first.productName,
          2 =>
            '${enrichedItems[0].productName}, ${enrichedItems[1].productName}',
          _ =>
            '${enrichedItems.first.productName} y ${enrichedItems.length - 1} más',
        };

        return PurchaseSummary(
          purchase: purchase,
          supplierName: purchase.supplierId == null
              ? null
              : supplierNames[purchase.supplierId],
          itemsSummaryText: summaryText,
          totalBaseUnitsMilli: totalUnitsMilli,
          items: enrichedItems,
        );
      }).toList();
    });
  }

  /// Atomically and idempotently records a merchandise purchase (RN04, RN05, RN08, CA04).
  Future<RecordPurchaseResult> recordPurchase({
    required String operationKey,
    String? supplierId,
    required String purchaseDate,
    String? invoiceRef,
    required List<PurchaseLineDraft> lines,
    int additionalCostsCop4 = 0,
    AdditionalCostAllocation additionalCostAllocation =
        AdditionalCostAllocation.proratedToCost,
    required PurchasePaymentMethod paymentMethod,
    int? cashPortionCop4,
    int? nequiPortionCop4,
    String? notes,
    List<String> shoppingListItemIds = const [],
  }) async {
    if (operationKey.trim().isEmpty) {
      throw ArgumentError.value(
        operationKey,
        'operationKey',
        'Operation key is required for idempotency.',
      );
    }
    if (lines.isEmpty) {
      throw ArgumentError('At least one purchase item is required.');
    }
    if (additionalCostsCop4 < 0) {
      throw ArgumentError.value(
        additionalCostsCop4,
        'additionalCostsCop4',
        'Additional costs cannot be negative.',
      );
    }

    return _db.transaction(() async {
      final existing =
          await (_db.select(_db.purchases)
                ..where((t) => t.operationKey.equals(operationKey)))
              .getSingleOrNull();

      if (existing != null) {
        final existingItems = await (_db.select(
          _db.purchaseItems,
        )..where((t) => t.purchaseId.equals(existing.id))).get();
        final existingUnits = existingItems.fold<int>(
          0,
          (sum, item) => sum + item.totalBaseUnitsMilli,
        );
        return RecordPurchaseResult(
          purchaseId: existing.id,
          operationKey: existing.operationKey,
          wasDuplicate: true,
          totalCop4: existing.totalCop4,
          totalBaseUnitsMilli: existingUnits,
        );
      }

      final computedLines = PurchaseCostCalculator.allocateAndComputeLines(
        lines: lines,
        additionalCostsCop4: additionalCostsCop4,
        allocation: additionalCostAllocation,
      );

      final subtotalCop4 = lines.fold<int>(
        0,
        (sum, line) => sum + line.lineCostCop4,
      );
      final totalCop4 = subtotalCop4 + additionalCostsCop4;

      if (paymentMethod == PurchasePaymentMethod.mixed) {
        final cash = cashPortionCop4 ?? 0;
        final nequi = nequiPortionCop4 ?? 0;
        if (cash < 0 || nequi < 0 || (cash + nequi) != totalCop4) {
          throw ArgumentError(
            'La suma de efectivo y Nequi en pago mixto debe coincidir con el total de la compra.',
          );
        }
      }

      final profile = await _db.select(_db.businessProfiles).getSingleOrNull();
      final costingMethod = profile == null
          ? CostingMethod.weightedAverage
          : CostingMethod.fromDb(profile.costingMethod);

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final nowTimestamp = now.toIso8601String();
      final purchaseId = _uuid.v7();

      await _db
          .into(_db.purchases)
          .insert(
            PurchasesCompanion.insert(
              id: purchaseId,
              operationKey: operationKey,
              supplierId: Value(supplierId),
              purchaseDate: purchaseDate,
              invoiceRef: Value(_emptyToNull(invoiceRef)),
              subtotalCop4: subtotalCop4,
              additionalCostsCop4: Value(additionalCostsCop4),
              additionalCostAllocation: Value(additionalCostAllocation.dbValue),
              totalCop4: totalCop4,
              paymentMethod: paymentMethod.dbValue,
              notes: Value(_emptyToNull(notes)),
              createdAt: nowIso,
            ),
          );

      var totalUnitsEnteredMilli = 0;

      for (final computed in computedLines) {
        final draft = computed.draft;
        final product = await (_db.select(
          _db.products,
        )..where((t) => t.id.equals(draft.productId))).getSingle();

        await _db
            .into(_db.purchaseItems)
            .insert(
              PurchaseItemsCompanion.insert(
                id: _uuid.v7(),
                purchaseId: purchaseId,
                productId: draft.productId,
                presentationId: Value(draft.presentationId),
                presentationNameSnapshot: Value(draft.presentationName),
                presentationQtyMilli: draft.presentationQtyMilli,
                unitsPerPresentationMilli: draft.unitsPerPresentationMilli,
                totalBaseUnitsMilli: computed.totalBaseUnitsMilli,
                lineCostCop4: draft.lineCostCop4,
                allocatedExtraCostCop4: Value(computed.allocatedExtraCostCop4),
                computedUnitCostCop4: computed.computedUnitCostCop4,
              ),
            );

        final updatedStockMilli =
            product.currentStockMilli + computed.totalBaseUnitsMilli;
        final updatedCostCop4 =
            PurchaseCostCalculator.computeUpdatedProductCostCop4(
              currentStockMilli: product.currentStockMilli,
              currentUnitCostCop4: product.currentUnitCostCop4,
              addedUnitsMilli: computed.totalBaseUnitsMilli,
              incomingUnitCostCop4: computed.computedUnitCostCop4,
              method: costingMethod,
            );

        await _db
            .into(_db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                id: _uuid.v7(),
                productId: draft.productId,
                movementDate: purchaseDate,
                movementType: StockMovementType.purchase.dbValue,
                quantityDeltaMilli: computed.totalBaseUnitsMilli,
                unitCostCop4: Value(computed.computedUnitCostCop4),
                referenceType: const Value('PURCHASE'),
                referenceId: Value(purchaseId),
                reason: Value(
                  _emptyToNull(invoiceRef) == null
                      ? 'Ingreso por compra'
                      : 'Ingreso por compra (${invoiceRef!.trim()})',
                ),
                createdAt: nowIso,
              ),
            );

        await (_db.update(
          _db.products,
        )..where((t) => t.id.equals(draft.productId))).write(
          ProductsCompanion(
            currentStockMilli: Value(updatedStockMilli),
            currentUnitCostCop4: Value(updatedCostCop4),
            costUpdatedAt: Value(purchaseDate),
            costSource: const Value('PURCHASE'),
            updatedAt: Value(nowIso),
          ),
        );

        await _db
            .into(_db.productCostHistories)
            .insert(
              ProductCostHistoriesCompanion.insert(
                id: _uuid.v7(),
                productId: draft.productId,
                unitCostCop4: updatedCostCop4,
                previousUnitCostCop4: Value(product.currentUnitCostCop4),
                sourceType: 'PURCHASE',
                sourceRefId: Value(purchaseId),
                effectiveDate: purchaseDate,
                createdAt: nowIso,
              ),
            );

        totalUnitsEnteredMilli += computed.totalBaseUnitsMilli;
      }

      // Record cash / Nequi outflow without creating duplicate expense records (RN05 / RN06).
      Future<void> insertOutflow({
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
                movementDate: purchaseDate,
                movementTimestamp: nowTimestamp,
                account: account,
                direction: 'OUT',
                category: 'PURCHASE_PAYMENT',
                amountCop4: amountCop4,
                referenceType: const Value('PURCHASE'),
                referenceId: Value(purchaseId),
                notes: Value(_emptyToNull(invoiceRef) ?? 'Pago de compra'),
                createdAt: nowIso,
              ),
            );
      }

      switch (paymentMethod) {
        case PurchasePaymentMethod.cash:
          await insertOutflow(
            suffix: 'cash',
            account: 'CASH_DRAWER',
            amountCop4: totalCop4,
          );
        case PurchasePaymentMethod.nequi:
          await insertOutflow(
            suffix: 'nequi',
            account: 'NEQUI_PERSONAL',
            amountCop4: totalCop4,
          );
        case PurchasePaymentMethod.mixed:
          await insertOutflow(
            suffix: 'cash',
            account: 'CASH_DRAWER',
            amountCop4: cashPortionCop4 ?? 0,
          );
          await insertOutflow(
            suffix: 'nequi',
            account: 'NEQUI_PERSONAL',
            amountCop4: nequiPortionCop4 ?? 0,
          );
        case PurchasePaymentMethod.externalPersonal:
          break;
      }

      if (shoppingListItemIds.isNotEmpty) {
        await (_db.update(
          _db.shoppingListItems,
        )..where((t) => t.id.isIn(shoppingListItemIds))).write(
          ShoppingListItemsCompanion(
            status: Value(ShoppingListStatus.purchased.dbValue),
            updatedAt: Value(nowIso),
          ),
        );
      }

      return RecordPurchaseResult(
        purchaseId: purchaseId,
        operationKey: operationKey,
        wasDuplicate: false,
        totalCop4: totalCop4,
        totalBaseUnitsMilli: totalUnitsEnteredMilli,
      );
    });
  }

  /// Streams planned shopping list entries enriched with product and stock info.
  Stream<List<ShoppingListEntry>> watchPlannedShoppingList() {
    final listStream =
        (_db.select(_db.shoppingListItems)
              ..where((t) => t.status.equals(ShoppingListStatus.planned.dbValue))
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
            .watch();
    final productsStream = _db.select(_db.products).watch();
    final presentationsStream = _db.select(_db.productPresentations).watch();

    return combineLatest3<
      List<ShoppingListItem>,
      List<Product>,
      List<ProductPresentation>,
      List<ShoppingListEntry>
    >(listStream, productsStream, presentationsStream, (
      items,
      products,
      presentations,
    ) {
      final productById = {for (final p in products) p.id: p};
      final presById = {for (final pr in presentations) pr.id: pr};

      return items.map((item) {
        final product = item.productId == null
            ? null
            : productById[item.productId];
        final pres = item.presentationId == null
            ? null
            : presById[item.presentationId];

        final prodName = product == null
            ? null
            : (product.variantLabel == null || product.variantLabel!.isEmpty
                  ? product.name
                  : '${product.name} · ${product.variantLabel}');

        return ShoppingListEntry(
          item: item,
          productName: prodName,
          presentationName: pres?.presentationName,
          currentStockMilli: product?.currentStockMilli,
          minStockMilli: product?.minStockMilli,
          unitsPerPresentationMilli: pres?.unitsPerPresentationMilli,
        );
      }).toList();
    });
  }

  /// Adds an item to the planned shopping list.
  Future<String> addShoppingListItem({
    String? productId,
    String? customItemName,
    String? presentationId,
    required int plannedQtyMilli,
    required int estimatedLineCostCop4,
    String? notes,
  }) async {
    if (productId == null &&
        (customItemName == null || customItemName.trim().isEmpty)) {
      throw ArgumentError('Must specify a product or custom item name.');
    }
    if (plannedQtyMilli <= 0) {
      throw ArgumentError.value(
        plannedQtyMilli,
        'plannedQtyMilli',
        'Planned quantity must be greater than zero.',
      );
    }
    if (estimatedLineCostCop4 < 0) {
      throw ArgumentError.value(
        estimatedLineCostCop4,
        'estimatedLineCostCop4',
        'Estimated cost cannot be negative.',
      );
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    final id = _uuid.v7();
    await _db
        .into(_db.shoppingListItems)
        .insert(
          ShoppingListItemsCompanion.insert(
            id: id,
            productId: Value(productId),
            customItemName: Value(_emptyToNull(customItemName)),
            presentationId: Value(presentationId),
            plannedQtyMilli: plannedQtyMilli,
            estimatedLineCostCop4: Value(estimatedLineCostCop4),
            status: Value(ShoppingListStatus.planned.dbValue),
            notes: Value(_emptyToNull(notes)),
            createdAt: nowIso,
            updatedAt: nowIso,
          ),
        );
    return id;
  }

  /// Suggests active low-stock products not yet on the planned shopping list.
  Future<int> suggestLowStockItems() async {
    return _db.transaction(() async {
      final activeProducts = await (_db.select(
        _db.products,
      )..where((t) => t.isActive.equals(true))).get();
      final plannedItems =
          await (_db.select(_db.shoppingListItems)..where(
                (t) => t.status.equals(ShoppingListStatus.planned.dbValue),
              ))
              .get();

      final alreadyPlannedIds = plannedItems
          .map((e) => e.productId)
          .whereType<String>()
          .toSet();

      var added = 0;
      final nowIso = DateTime.now().toUtc().toIso8601String();

      for (final product in activeProducts) {
        if (product.minStockMilli <= 0 ||
            product.currentStockMilli > product.minStockMilli ||
            alreadyPlannedIds.contains(product.id)) {
          continue;
        }

        final deficit = product.minStockMilli - product.currentStockMilli;
        final suggestedQtyMilli = math.max(deficit, Quantity.scale);
        final estimatedCostCop4 = product.currentUnitCostCop4 == null
            ? 0
            : ((BigInt.from(product.currentUnitCostCop4!) *
                          BigInt.from(suggestedQtyMilli)) ~/
                      BigInt.from(Quantity.scale))
                  .toInt();

        await _db
            .into(_db.shoppingListItems)
            .insert(
              ShoppingListItemsCompanion.insert(
                id: _uuid.v7(),
                productId: Value(product.id),
                plannedQtyMilli: suggestedQtyMilli,
                estimatedLineCostCop4: Value(estimatedCostCop4),
                status: Value(ShoppingListStatus.planned.dbValue),
                notes: const Value('Sugerido por stock mínimo'),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
        added++;
      }
      return added;
    });
  }

  /// Updates the lifecycle status of a planned shopping list item.
  Future<void> updateShoppingListStatus(
    String id,
    ShoppingListStatus status,
  ) async {
    await (_db.update(
      _db.shoppingListItems,
    )..where((t) => t.id.equals(id))).write(
      ShoppingListItemsCompanion(
        status: Value(status.dbValue),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Removes an item from the shopping list.
  Future<void> deleteShoppingListItem(String id) async {
    await (_db.delete(
      _db.shoppingListItems,
    )..where((t) => t.id.equals(id))).go();
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
