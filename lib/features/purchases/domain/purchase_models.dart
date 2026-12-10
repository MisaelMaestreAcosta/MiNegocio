import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';

/// Payment channel used to settle a merchandise purchase.
enum PurchasePaymentMethod {
  cash('CASH'),
  nequi('NEQUI'),
  mixed('MIXED'),
  externalPersonal('EXTERNAL_PERSONAL');

  final String dbValue;

  const PurchasePaymentMethod(this.dbValue);

  static PurchasePaymentMethod fromDb(String raw) {
    return PurchasePaymentMethod.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => PurchasePaymentMethod.cash,
    );
  }
}

/// Strategy for handling transport/freight or additional purchase costs (RN05).
enum AdditionalCostAllocation {
  proratedToCost('PRORATED_TO_COST'),
  separateExpense('SEPARATE_EXPENSE'),
  none('NONE');

  final String dbValue;

  const AdditionalCostAllocation(this.dbValue);
}

/// Inventory costing rule stored in `business_profile` (RN05).
enum CostingMethod {
  weightedAverage('WEIGHTED_AVERAGE'),
  lastCost('LAST_COST');

  final String dbValue;

  const CostingMethod(this.dbValue);

  static CostingMethod fromDb(String raw) {
    return CostingMethod.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => CostingMethod.weightedAverage,
    );
  }
}

/// Lifecycle state for planned shopping list items.
enum ShoppingListStatus {
  planned('PLANNED'),
  purchased('PURCHASED'),
  discarded('DISCARDED');

  final String dbValue;

  const ShoppingListStatus(this.dbValue);
}

/// Draft line item submitted when recording a purchase.
class PurchaseLineDraft {
  final String productId;
  final String productName;
  final String? presentationId;
  final String? presentationName;
  final int presentationQtyMilli;
  final int unitsPerPresentationMilli;
  final int lineCostCop4;

  const PurchaseLineDraft({
    required this.productId,
    required this.productName,
    this.presentationId,
    this.presentationName,
    required this.presentationQtyMilli,
    required this.unitsPerPresentationMilli,
    required this.lineCostCop4,
  });
}

/// Evaluated purchase line with exact base units and unit cost in COP4.
class ComputedPurchaseLine {
  final PurchaseLineDraft draft;
  final int totalBaseUnitsMilli;
  final int allocatedExtraCostCop4;
  final int computedUnitCostCop4;

  const ComputedPurchaseLine({
    required this.draft,
    required this.totalBaseUnitsMilli,
    required this.allocatedExtraCostCop4,
    required this.computedUnitCostCop4,
  });
}

/// Result of recording a purchase atomically and idempotently (CA04).
class RecordPurchaseResult {
  final String purchaseId;
  final String operationKey;
  final bool wasDuplicate;
  final int totalCop4;
  final int totalBaseUnitsMilli;

  const RecordPurchaseResult({
    required this.purchaseId,
    required this.operationKey,
    required this.wasDuplicate,
    required this.totalCop4,
    required this.totalBaseUnitsMilli,
  });
}

/// Purchase item enriched with product metadata for UI rendering.
class PurchaseItemWithProduct {
  final PurchaseItem item;
  final String productName;
  final String baseUnit;

  const PurchaseItemWithProduct({
    required this.item,
    required this.productName,
    required this.baseUnit,
  });
}

/// Read model for displaying recorded purchases in the Purchases table.
class PurchaseSummary {
  final Purchase purchase;
  final String? supplierName;
  final String itemsSummaryText;
  final int totalBaseUnitsMilli;
  final List<PurchaseItemWithProduct> items;

  const PurchaseSummary({
    required this.purchase,
    required this.supplierName,
    required this.itemsSummaryText,
    required this.totalBaseUnitsMilli,
    required this.items,
  });

  Money get total => Money.fromCop4(purchase.totalCop4);
  Quantity get totalBaseUnits => Quantity.fromMilli(totalBaseUnitsMilli);
  PurchasePaymentMethod get paymentMethod =>
      PurchasePaymentMethod.fromDb(purchase.paymentMethod);
}

/// Read model for displaying active suppliers with their latest purchase date.
class SupplierSummary {
  final Supplier supplier;
  final String? lastPurchaseDate;
  final int purchaseCount;

  const SupplierSummary({
    required this.supplier,
    required this.lastPurchaseDate,
    required this.purchaseCount,
  });
}

/// Read model for planned shopping list items compared against budget.
class ShoppingListEntry {
  final ShoppingListItem item;
  final String? productName;
  final String? presentationName;
  final int? currentStockMilli;
  final int? minStockMilli;
  final int? unitsPerPresentationMilli;

  const ShoppingListEntry({
    required this.item,
    required this.productName,
    required this.presentationName,
    required this.currentStockMilli,
    required this.minStockMilli,
    required this.unitsPerPresentationMilli,
  });

  String get displayLabel =>
      productName ?? item.customItemName ?? 'Artículo sin nombre';

  Quantity get plannedQty => Quantity.fromMilli(item.plannedQtyMilli);
  Money get estimatedCost => Money.fromCop4(item.estimatedLineCostCop4);
}
