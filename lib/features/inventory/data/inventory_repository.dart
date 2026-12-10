import 'dart:async';

import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_excel_parser.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:uuid/uuid.dart';

/// Persists and queries catalog products, presentations, stock movements and Excel imports.
class InventoryRepository {
  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  InventoryRepository(this._db);

  /// Streams active products enriched with category and verified presentations.
  Stream<List<ProductSummary>> watchProductSummaries({
    String searchQuery = '',
    InventoryFilter filter = InventoryFilter.all,
  }) {
    final productsStream =
        (_db.select(_db.products)
              ..where((t) => t.isActive.equals(true))
              ..orderBy([(t) => OrderingTerm.asc(t.name)]))
            .watch();

    final categoriesStream =
        (_db.select(_db.categories)..where((t) => t.isActive.equals(true)))
            .watch();

    final presentationsStream = (_db.select(
      _db.productPresentations,
    )..where((t) => t.isActive.equals(true))).watch();

    return _combineLatest3<
      List<Product>,
      List<Category>,
      List<ProductPresentation>,
      List<ProductSummary>
    >(productsStream, categoriesStream, presentationsStream, (
      products,
      categories,
      presentations,
    ) {
      final categoryById = {for (final c in categories) c.id: c.name};
      final presentationsByProduct = <String, List<ProductPresentation>>{};
      for (final pres in presentations) {
        presentationsByProduct.putIfAbsent(pres.productId, () => []).add(pres);
      }

      final normalizedSearch = searchQuery.trim().toLowerCase();
      final results = <ProductSummary>[];

      for (final product in products) {
        final summary = ProductSummary(
          product: product,
          categoryName: product.categoryId == null
              ? null
              : categoryById[product.categoryId],
          presentations: presentationsByProduct[product.id] ?? const [],
        );

        if (normalizedSearch.isNotEmpty) {
          final matchesName = summary.displayName.toLowerCase().contains(
            normalizedSearch,
          );
          final matchesCategory = (summary.categoryName ?? '')
              .toLowerCase()
              .contains(normalizedSearch);
          if (!matchesName && !matchesCategory) continue;
        }

        final matchesFilter = switch (filter) {
          InventoryFilter.all => true,
          InventoryFilter.lowStock => summary.isBelowMinimum,
          InventoryFilter.pendingCost => summary.profitability.isCostPending,
          InventoryFilter.lossMargin => summary.profitability.isLoss,
        };
        if (matchesFilter) {
          results.add(summary);
        }
      }

      return results;
    });
  }

  /// Streams the count of active products at or below their minimum stock threshold.
  Stream<int> watchLowStockCount() {
    return (_db.select(
      _db.products,
    )..where((t) => t.isActive.equals(true))).watch().map(
      (rows) => rows
          .where((p) => p.minStockMilli > 0 && p.currentStockMilli <= p.minStockMilli)
          .length,
    );
  }

  /// Streams active categories ordered alphabetically.
  Stream<List<Category>> watchCategories() {
    return (_db.select(_db.categories)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  /// Streams the latest stock ledger movements for a given [productId].
  Stream<List<InventoryMovement>> watchMovementsForProduct(String productId) {
    return (_db.select(_db.inventoryMovements)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.movementDate),
            (t) => OrderingTerm.desc(t.createdAt),
          ])
          ..limit(30))
        .watch();
  }

  /// Finds an existing category (case-insensitive) or creates a new active one.
  Future<String> ensureCategory(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Category name cannot be empty.');
    }

    final existing = await _db.select(_db.categories).get();
    for (final cat in existing) {
      if (cat.name.trim().toLowerCase() == trimmed.toLowerCase()) {
        if (!cat.isActive) {
          await (_db.update(
            _db.categories,
          )..where((t) => t.id.equals(cat.id))).write(
            CategoriesCompanion(
              isActive: const Value(true),
              updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
            ),
          );
        }
        return cat.id;
      }
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    final id = _uuid.v7();
    await _db
        .into(_db.categories)
        .insert(
          CategoriesCompanion.insert(
            id: id,
            name: trimmed,
            createdAt: nowIso,
            updatedAt: nowIso,
          ),
        );
    return id;
  }

  /// Creates or updates a catalog product and records initial stock/cost history.
  Future<String> saveProduct({
    String? existingId,
    required String name,
    String? variantLabel,
    String? categoryName,
    String baseUnit = 'unidad',
    required Money salePrice,
    Money? unitCost,
    int minStockMilli = 0,
    int initialStockMilli = 0,
    String? presentationName,
    int? unitsPerPresentationMilli,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Product name cannot be empty.');
    }
    if (salePrice.isNegative) {
      throw ArgumentError.value(
        salePrice,
        'salePrice',
        'Sale price cannot be negative.',
      );
    }
    if (unitCost != null && unitCost.isNegative) {
      throw ArgumentError.value(
        unitCost,
        'unitCost',
        'Unit cost cannot be negative.',
      );
    }
    if (minStockMilli < 0) {
      throw ArgumentError.value(
        minStockMilli,
        'minStockMilli',
        'Minimum stock cannot be negative.',
      );
    }

    final trimmedVariant = variantLabel?.trim();
    final effectiveVariant =
        (trimmedVariant == null || trimmedVariant.isEmpty)
        ? null
        : trimmedVariant;

    return _db.transaction(() async {
      final activeProducts = await (_db.select(
        _db.products,
      )..where((t) => t.isActive.equals(true))).get();
      final targetIdentity = buildProductIdentityKey(
        trimmedName,
        effectiveVariant,
      );
      for (final other in activeProducts) {
        if (other.id != existingId &&
            buildProductIdentityKey(other.name, other.variantLabel) ==
                targetIdentity) {
          throw StateError(
            'Ya existe un producto activo con ese nombre y variante.',
          );
        }
      }

      final categoryId =
          (categoryName != null && categoryName.trim().isNotEmpty)
          ? await ensureCategory(categoryName)
          : null;

      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final todayIso = formatIsoDate(now);

      if (existingId == null) {
        if (initialStockMilli < 0) {
          throw ArgumentError.value(
            initialStockMilli,
            'initialStockMilli',
            'Initial stock cannot be negative.',
          );
        }
        final productId = _uuid.v7();

        await _db
            .into(_db.products)
            .insert(
              ProductsCompanion.insert(
                id: productId,
                categoryId: Value(categoryId),
                name: trimmedName,
                variantLabel: Value(effectiveVariant),
                baseUnit: Value(baseUnit.trim().isEmpty ? 'unidad' : baseUnit.trim()),
                salePriceCop4: salePrice.cop4,
                currentUnitCostCop4: Value(unitCost?.cop4),
                costUpdatedAt: Value(unitCost == null ? null : todayIso),
                costSource: Value(unitCost == null ? null : 'MANUAL_ESTIMATE'),
                minStockMilli: Value(minStockMilli),
                currentStockMilli: Value(initialStockMilli),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );

        if (initialStockMilli > 0) {
          await _db
              .into(_db.inventoryMovements)
              .insert(
                InventoryMovementsCompanion.insert(
                  id: _uuid.v7(),
                  productId: productId,
                  movementDate: todayIso,
                  movementType: StockMovementType.opening.dbValue,
                  quantityDeltaMilli: initialStockMilli,
                  unitCostCop4: Value(unitCost?.cop4),
                  referenceType: const Value('MANUAL'),
                  referenceId: Value(productId),
                  reason: const Value('Saldo inicial de producto'),
                  createdAt: nowIso,
                ),
              );
        }

        if (unitCost != null) {
          await _db
              .into(_db.productCostHistories)
              .insert(
                ProductCostHistoriesCompanion.insert(
                  id: _uuid.v7(),
                  productId: productId,
                  unitCostCop4: unitCost.cop4,
                  previousUnitCostCop4: const Value(null),
                  sourceType: 'MANUAL_ADJUSTMENT',
                  sourceRefId: Value(productId),
                  effectiveDate: todayIso,
                  createdAt: nowIso,
                ),
              );
        }

        if (presentationName != null &&
            presentationName.trim().isNotEmpty &&
            unitsPerPresentationMilli != null &&
            unitsPerPresentationMilli > 0) {
          await savePresentation(
            productId: productId,
            name: presentationName,
            unitsPerPresentationMilli: unitsPerPresentationMilli,
          );
        }

        return productId;
      } else {
        final current = await (_db.select(
          _db.products,
        )..where((t) => t.id.equals(existingId))).getSingle();

        final costChanged = current.currentUnitCostCop4 != unitCost?.cop4;

        await (_db.update(
          _db.products,
        )..where((t) => t.id.equals(existingId))).write(
          ProductsCompanion(
            categoryId: Value(categoryId),
            name: Value(trimmedName),
            variantLabel: Value(effectiveVariant),
            baseUnit: Value(baseUnit.trim().isEmpty ? 'unidad' : baseUnit.trim()),
            salePriceCop4: Value(salePrice.cop4),
            currentUnitCostCop4: Value(unitCost?.cop4),
            costUpdatedAt: unitCost == null
                ? const Value(null)
                : Value(costChanged ? todayIso : current.costUpdatedAt),
            costSource: unitCost == null
                ? const Value(null)
                : Value(
                    costChanged ? 'MANUAL_ESTIMATE' : current.costSource,
                  ),
            minStockMilli: Value(minStockMilli),
            updatedAt: Value(nowIso),
          ),
        );

        if (costChanged && unitCost != null) {
          await _db
              .into(_db.productCostHistories)
              .insert(
                ProductCostHistoriesCompanion.insert(
                  id: _uuid.v7(),
                  productId: existingId,
                  unitCostCop4: unitCost.cop4,
                  previousUnitCostCop4: Value(current.currentUnitCostCop4),
                  sourceType: 'MANUAL_ADJUSTMENT',
                  sourceRefId: Value(existingId),
                  effectiveDate: todayIso,
                  createdAt: nowIso,
                ),
              );
        }

        return existingId;
      }
    });
  }

  /// Soft-deletes a product while preserving all historical references.
  Future<void> deactivateProduct(String productId) async {
    await (_db.update(
      _db.products,
    )..where((t) => t.id.equals(productId))).write(
      ProductsCompanion(
        isActive: const Value(false),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Adds or reactivates a bulk presentation conversion rule (e.g. Box x12 -> 12 units).
  Future<String> savePresentation({
    required String productId,
    required String name,
    required int unitsPerPresentationMilli,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(
        name,
        'name',
        'Presentation name cannot be empty.',
      );
    }
    if (unitsPerPresentationMilli <= 0) {
      throw ArgumentError.value(
        unitsPerPresentationMilli,
        'unitsPerPresentationMilli',
        'Units per presentation must be greater than zero.',
      );
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    final existing = await (_db.select(
      _db.productPresentations,
    )..where((t) => t.productId.equals(productId))).get();

    for (final item in existing) {
      if (item.presentationName.trim().toLowerCase() == trimmed.toLowerCase()) {
        await (_db.update(
          _db.productPresentations,
        )..where((t) => t.id.equals(item.id))).write(
          ProductPresentationsCompanion(
            unitsPerPresentationMilli: Value(unitsPerPresentationMilli),
            isVerified: const Value(true),
            isActive: const Value(true),
            updatedAt: Value(nowIso),
          ),
        );
        return item.id;
      }
    }

    final id = _uuid.v7();
    await _db
        .into(_db.productPresentations)
        .insert(
          ProductPresentationsCompanion.insert(
            id: id,
            productId: productId,
            presentationName: trimmed,
            unitsPerPresentationMilli: unitsPerPresentationMilli,
            createdAt: nowIso,
            updatedAt: nowIso,
          ),
        );
    return id;
  }

  /// Soft-deletes a product presentation conversion rule.
  Future<void> deactivatePresentation(String presentationId) async {
    await (_db.update(
      _db.productPresentations,
    )..where((t) => t.id.equals(presentationId))).write(
      ProductPresentationsCompanion(
        isActive: const Value(false),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  /// Records a justified inventory adjustment in a single ACID transaction (RN04).
  Future<String> recordStockAdjustment({
    required String productId,
    required StockMovementType type,
    required int quantityDeltaMilli,
    required String reason,
    String? movementDate,
  }) async {
    if (quantityDeltaMilli == 0) {
      throw ArgumentError.value(
        quantityDeltaMilli,
        'quantityDeltaMilli',
        'Adjustment quantity cannot be zero.',
      );
    }
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty) {
      throw ArgumentError.value(
        reason,
        'reason',
        'A reason is required for stock adjustments.',
      );
    }

    return _db.transaction(() async {
      final product = await (_db.select(
        _db.products,
      )..where((t) => t.id.equals(productId))).getSingle();

      final newStockMilli = product.currentStockMilli + quantityDeltaMilli;
      final now = DateTime.now();
      final nowIso = now.toUtc().toIso8601String();
      final effectiveDate = movementDate ?? formatIsoDate(now);
      final movementId = _uuid.v7();

      await _db
          .into(_db.inventoryMovements)
          .insert(
            InventoryMovementsCompanion.insert(
              id: movementId,
              productId: productId,
              movementDate: effectiveDate,
              movementType: type.dbValue,
              quantityDeltaMilli: quantityDeltaMilli,
              unitCostCop4: Value(product.currentUnitCostCop4),
              referenceType: const Value('MANUAL'),
              referenceId: Value(movementId),
              reason: Value(cleanReason),
              createdAt: nowIso,
            ),
          );

      await (_db.update(
        _db.products,
      )..where((t) => t.id.equals(productId))).write(
        ProductsCompanion(
          currentStockMilli: Value(newStockMilli),
          updatedAt: Value(nowIso),
        ),
      );

      return movementId;
    });
  }

  /// Parses an `.xlsx` file and checks duplicates/idempotency against the database.
  Future<ExcelImportPreview> previewExcelOpeningImport({
    required Uint8List bytes,
    required String filename,
    required String countDate,
  }) async {
    final activeProducts = await (_db.select(
      _db.products,
    )..where((t) => t.isActive.equals(true))).get();
    final existingKeys = activeProducts
        .map((p) => buildProductIdentityKey(p.name, p.variantLabel))
        .toSet();

    final parsed = InventoryExcelParser.parseBytes(
      bytes: bytes,
      filename: filename,
      countDate: countDate,
      existingProductKeys: existingKeys,
    );

    final priorImport =
        await (_db.select(_db.inventoryImports)
              ..where((t) => t.operationKey.equals(parsed.operationKey)))
            .getSingleOrNull();

    return parsed.copyWith(isAlreadyImported: priorImport != null);
  }

  /// Commits a validated opening Excel import once using [ExcelImportPreview.operationKey] (CA04).
  Future<ExcelImportResult> commitExcelOpeningImport(
    ExcelImportPreview preview,
  ) async {
    return _db.transaction(() async {
      final existingImport =
          await (_db.select(_db.inventoryImports)
                ..where((t) => t.operationKey.equals(preview.operationKey)))
              .getSingleOrNull();

      if (existingImport != null) {
        return ExcelImportResult(
          importId: existingImport.id,
          operationKey: existingImport.operationKey,
          wasDuplicateBatch: true,
          importedCount: 0,
          skippedCount: preview.validRows.length,
        );
      }

      if (preview.validRows.isEmpty) {
        throw StateError('No hay filas válidas para importar.');
      }

      final nowIso = DateTime.now().toUtc().toIso8601String();
      final importId = _uuid.v7();

      await _db
          .into(_db.inventoryImports)
          .insert(
            InventoryImportsCompanion.insert(
              id: importId,
              operationKey: preview.operationKey,
              importType: 'OPENING_BALANCE',
              sourceFilename: preview.sourceFilename,
              countDate: preview.countDate,
              totalRows: preview.totalRows,
              importedRows: preview.validRows.length,
              skippedRows:
                  preview.duplicateRows.length + preview.errorRows.length,
              createdAt: nowIso,
            ),
          );

      final categoryCache = <String, String>{};
      for (final row in preview.validRows) {
        String? categoryId;
        if (row.categoryName != null && row.categoryName!.trim().isNotEmpty) {
          final key = row.categoryName!.trim().toLowerCase();
          categoryId = categoryCache[key];
          if (categoryId == null) {
            categoryId = await ensureCategory(row.categoryName!);
            categoryCache[key] = categoryId;
          }
        }

        final productId = _uuid.v7();
        await _db
            .into(_db.products)
            .insert(
              ProductsCompanion.insert(
                id: productId,
                categoryId: Value(categoryId),
                name: row.name,
                variantLabel: Value(row.variantLabel),
                baseUnit: Value(row.baseUnit),
                salePriceCop4: row.salePriceCop4,
                currentUnitCostCop4: Value(row.unitCostCop4),
                costUpdatedAt: Value(
                  row.unitCostCop4 == null ? null : preview.countDate,
                ),
                costSource: Value(
                  row.unitCostCop4 == null ? null : 'OPENING_IMPORT',
                ),
                minStockMilli: Value(row.minStockMilli),
                currentStockMilli: Value(row.openingQtyMilli),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );

        if (row.openingQtyMilli > 0) {
          await _db
              .into(_db.inventoryMovements)
              .insert(
                InventoryMovementsCompanion.insert(
                  id: _uuid.v7(),
                  productId: productId,
                  movementDate: preview.countDate,
                  movementType: StockMovementType.opening.dbValue,
                  quantityDeltaMilli: row.openingQtyMilli,
                  unitCostCop4: Value(row.unitCostCop4),
                  referenceType: const Value('IMPORT'),
                  referenceId: Value(importId),
                  reason: Value('Conteo inicial (${preview.sourceFilename})'),
                  createdAt: nowIso,
                ),
              );
        }

        if (row.unitCostCop4 != null) {
          await _db
              .into(_db.productCostHistories)
              .insert(
                ProductCostHistoriesCompanion.insert(
                  id: _uuid.v7(),
                  productId: productId,
                  unitCostCop4: row.unitCostCop4!,
                  previousUnitCostCop4: const Value(null),
                  sourceType: 'OPENING_IMPORT',
                  sourceRefId: Value(importId),
                  effectiveDate: preview.countDate,
                  createdAt: nowIso,
                ),
              );
        }

        if (row.presentationName != null &&
            row.unitsPerPresentationMilli != null &&
            row.unitsPerPresentationMilli! > 0) {
          await _db
              .into(_db.productPresentations)
              .insert(
                ProductPresentationsCompanion.insert(
                  id: _uuid.v7(),
                  productId: productId,
                  presentationName: row.presentationName!,
                  unitsPerPresentationMilli: row.unitsPerPresentationMilli!,
                  createdAt: nowIso,
                  updatedAt: nowIso,
                ),
              );
        }
      }

      return ExcelImportResult(
        importId: importId,
        operationKey: preview.operationKey,
        wasDuplicateBatch: false,
        importedCount: preview.validRows.length,
        skippedCount: preview.duplicateRows.length + preview.errorRows.length,
      );
    });
  }

  /// Combines three streams without requiring an external Rx package.
  static Stream<R> _combineLatest3<A, B, C, R>(
    Stream<A> streamA,
    Stream<B> streamB,
    Stream<C> streamC,
    R Function(A a, B b, C c) combiner,
  ) {
    late StreamController<R> controller;
    StreamSubscription<A>? subA;
    StreamSubscription<B>? subB;
    StreamSubscription<C>? subC;

    A? latestA;
    B? latestB;
    C? latestC;
    var hasA = false;
    var hasB = false;
    var hasC = false;

    void emitIfReady() {
      if (hasA && hasB && hasC && !controller.isClosed) {
        controller.add(combiner(latestA as A, latestB as B, latestC as C));
      }
    }

    controller = StreamController<R>(
      onListen: () {
        subA = streamA.listen((v) {
          latestA = v;
          hasA = true;
          emitIfReady();
        }, onError: controller.addError);
        subB = streamB.listen((v) {
          latestB = v;
          hasB = true;
          emitIfReady();
        }, onError: controller.addError);
        subC = streamC.listen((v) {
          latestC = v;
          hasC = true;
          emitIfReady();
        }, onError: controller.addError);
      },
      onCancel: () async {
        await Future.wait([
          if (subA != null) subA!.cancel(),
          if (subB != null) subB!.cancel(),
          if (subC != null) subC!.cancel(),
        ]);
      },
    );

    return controller.stream;
  }
}
