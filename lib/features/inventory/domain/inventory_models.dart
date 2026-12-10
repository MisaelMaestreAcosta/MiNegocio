import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';

/// Inventory movement classification persisted in `inventory_movements` (RN04).
enum StockMovementType {
  opening('OPENING'),
  purchase('PURCHASE'),
  sale('SALE'),
  saleReturnResellable('SALE_RETURN_RESELLABLE'),
  supplyConsumption('SUPPLY_CONSUMPTION'),
  damage('DAMAGE'),
  loss('LOSS'),
  personalWithdrawal('PERSONAL_WITHDRAWAL'),
  countAdjustment('COUNT_ADJUSTMENT');

  final String dbValue;

  const StockMovementType(this.dbValue);
}

/// Filter chips available on the inventory catalog screen.
enum InventoryFilter { all, lowStock, pendingCost, lossMargin }

/// Aggregated view model combining a [Product], its category and presentations.
class ProductSummary {
  final Product product;
  final String? categoryName;
  final List<ProductPresentation> presentations;

  const ProductSummary({
    required this.product,
    required this.categoryName,
    required this.presentations,
  });

  Money get salePrice => Money.fromCop4(product.salePriceCop4);

  Money? get unitCost => product.currentUnitCostCop4 == null
      ? null
      : Money.fromCop4(product.currentUnitCostCop4!);

  UnitProfitability get profitability =>
      ProfitabilityCalculator.evaluate(salePrice: salePrice, unitCost: unitCost);

  Quantity get currentStock => Quantity.fromMilli(product.currentStockMilli);

  Quantity get minStock => Quantity.fromMilli(product.minStockMilli);

  bool get isBelowMinimum =>
      product.minStockMilli > 0 &&
      product.currentStockMilli <= product.minStockMilli;

  String get displayName {
    final variant = product.variantLabel?.trim();
    if (variant == null || variant.isEmpty) {
      return product.name;
    }
    return '${product.name} · $variant';
  }
}

/// Normalized key used to detect duplicate products by name and variant.
String buildProductIdentityKey(String name, String? variantLabel) {
  final cleanName = name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  final cleanVariant =
      (variantLabel ?? '').trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  return '$cleanName|$cleanVariant';
}

/// Validation status for a single row parsed from an Excel sheet.
enum ExcelRowStatus { valid, duplicate, error }

/// Parsed representation of one Excel row for opening inventory preview.
class ExcelImportRow {
  final int rowNumber;
  final String name;
  final String? variantLabel;
  final String? categoryName;
  final String baseUnit;
  final int openingQtyMilli;
  final int salePriceCop4;
  final int? unitCostCop4;
  final int minStockMilli;
  final String? presentationName;
  final int? unitsPerPresentationMilli;
  final ExcelRowStatus status;
  final String? issueMessage;

  const ExcelImportRow({
    required this.rowNumber,
    required this.name,
    required this.variantLabel,
    required this.categoryName,
    required this.baseUnit,
    required this.openingQtyMilli,
    required this.salePriceCop4,
    required this.unitCostCop4,
    required this.minStockMilli,
    required this.presentationName,
    required this.unitsPerPresentationMilli,
    required this.status,
    required this.issueMessage,
  });
}

/// Complete preview result before committing an Excel opening inventory import.
class ExcelImportPreview {
  final String operationKey;
  final String sourceFilename;
  final String countDate;
  final List<ExcelImportRow> validRows;
  final List<ExcelImportRow> duplicateRows;
  final List<ExcelImportRow> errorRows;
  final bool isAlreadyImported;

  const ExcelImportPreview({
    required this.operationKey,
    required this.sourceFilename,
    required this.countDate,
    required this.validRows,
    required this.duplicateRows,
    required this.errorRows,
    this.isAlreadyImported = false,
  });

  int get totalRows =>
      validRows.length + duplicateRows.length + errorRows.length;

  bool get canImport => !isAlreadyImported && validRows.isNotEmpty;

  ExcelImportPreview copyWith({bool? isAlreadyImported}) {
    return ExcelImportPreview(
      operationKey: operationKey,
      sourceFilename: sourceFilename,
      countDate: countDate,
      validRows: validRows,
      duplicateRows: duplicateRows,
      errorRows: errorRows,
      isAlreadyImported: isAlreadyImported ?? this.isAlreadyImported,
    );
  }
}

/// Result returned after attempting to commit an Excel opening import (CA04).
class ExcelImportResult {
  final String importId;
  final String operationKey;
  final bool wasDuplicateBatch;
  final int importedCount;
  final int skippedCount;

  const ExcelImportResult({
    required this.importId,
    required this.operationKey,
    required this.wasDuplicateBatch,
    required this.importedCount,
    required this.skippedCount,
  });
}
