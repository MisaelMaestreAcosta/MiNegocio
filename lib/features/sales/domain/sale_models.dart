import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';

/// Lifecycle status of a confirmed counter sale.
enum SaleStatus {
  confirmed('CONFIRMED'),
  partiallyReturned('PARTIALLY_RETURNED'),
  fullyReturned('FULLY_RETURNED'),
  voided('VOIDED');

  final String dbValue;

  const SaleStatus(this.dbValue);

  static SaleStatus fromDb(String raw) {
    return SaleStatus.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => SaleStatus.confirmed,
    );
  }
}

/// Payment method accepted at the stationery counter.
enum SalePaymentMethod {
  cash('CASH'),
  nequi('NEQUI'),
  mixed('MIXED');

  final String dbValue;

  const SalePaymentMethod(this.dbValue);

  static SalePaymentMethod fromDb(String raw) {
    return SalePaymentMethod.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => SalePaymentMethod.cash,
    );
  }
}

/// Kind of item sold in a [SaleItem] line.
enum SaleLineType {
  product('PRODUCT'),
  service('SERVICE');

  final String dbValue;

  const SaleLineType(this.dbValue);

  static SaleLineType fromDb(String raw) {
    return SaleLineType.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => SaleLineType.product,
    );
  }
}

/// Reliability classification of the historical unit cost frozen on a sale line (RN01).
enum SaleItemCostStatus {
  confirmed('CONFIRMED'),
  estimated('ESTIMATED'),
  pending('PENDING');

  final String dbValue;

  const SaleItemCostStatus(this.dbValue);

  static SaleItemCostStatus fromDb(String raw) {
    return SaleItemCostStatus.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => SaleItemCostStatus.pending,
    );
  }
}

/// Tracks whether a detailed sale is already covered by a daily declared total (RN02).
enum SaleClosureInclusion {
  includedInDeclared('INCLUDED_IN_DECLARED'),
  additionalToDeclared('ADDITIONAL_TO_DECLARED');

  final String dbValue;

  const SaleClosureInclusion(this.dbValue);

  static SaleClosureInclusion fromDb(String raw) {
    return SaleClosureInclusion.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => SaleClosureInclusion.includedInDeclared,
    );
  }
}

/// Kind of post-sale correction (refund vs exchange).
enum ReturnType {
  refund('REFUND'),
  exchange('EXCHANGE');

  final String dbValue;

  const ReturnType(this.dbValue);

  static ReturnType fromDb(String raw) {
    return ReturnType.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => ReturnType.refund,
    );
  }
}

/// Account or credit used to settle a return.
enum RefundMethod {
  cash('CASH'),
  nequi('NEQUI'),
  exchangeCredit('EXCHANGE_CREDIT'),
  none('NONE');

  final String dbValue;

  const RefundMethod(this.dbValue);

  static RefundMethod fromDb(String raw) {
    return RefundMethod.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => RefundMethod.cash,
    );
  }
}

/// Condition of a returned product determining whether it re-enters sellable stock (RN03).
enum ReturnedItemCondition {
  resellable('RESELLABLE'),
  damaged('DAMAGED');

  final String dbValue;

  const ReturnedItemCondition(this.dbValue);

  static ReturnedItemCondition fromDb(String raw) {
    return ReturnedItemCondition.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => ReturnedItemCondition.resellable,
    );
  }
}

/// Draft line item submitted when creating a new counter sale.
class SaleLineDraft {
  final SaleLineType lineType;
  final String? productId;
  final String? serviceId;
  final String itemName;
  final int quantityMilli;
  final int unitPriceCop4;

  const SaleLineDraft({
    required this.lineType,
    this.productId,
    this.serviceId,
    required this.itemName,
    required this.quantityMilli,
    required this.unitPriceCop4,
  });
}

/// Result of recording a sale atomically and idempotently (CA10).
class RecordSaleResult {
  final String saleId;
  final String receiptNumber;
  final String operationKey;
  final bool wasDuplicate;
  final int grossTotalCop4;
  final int? cashReceivedCop4;
  final int changeGivenCop4;

  const RecordSaleResult({
    required this.saleId,
    required this.receiptNumber,
    required this.operationKey,
    required this.wasDuplicate,
    required this.grossTotalCop4,
    required this.cashReceivedCop4,
    required this.changeGivenCop4,
  });
}

/// Draft line item submitted when recording a return or exchange.
class ReturnLineDraft {
  final String originalSaleItemId;
  final int quantityReturnedMilli;
  final ReturnedItemCondition itemCondition;
  final int refundLineCop4;

  const ReturnLineDraft({
    required this.originalSaleItemId,
    required this.quantityReturnedMilli,
    required this.itemCondition,
    required this.refundLineCop4,
  });
}

/// Result of recording a return atomically and idempotently (CA05).
class RecordReturnResult {
  final String returnId;
  final String operationKey;
  final bool wasDuplicate;
  final int refundAmountCop4;
  final int newSaleNetTotalCop4;

  const RecordReturnResult({
    required this.returnId,
    required this.operationKey,
    required this.wasDuplicate,
    required this.refundAmountCop4,
    required this.newSaleNetTotalCop4,
  });
}

/// Return header paired with its returned line items for inspection.
class SaleReturnSummary {
  final SaleReturn header;
  final List<SaleReturnItem> items;

  const SaleReturnSummary({required this.header, required this.items});
}

/// Enriched read model for a confirmed sale including net collections and returns.
class SaleSummary {
  final Sale sale;
  final List<SaleItem> items;
  final List<SaleReturnSummary> returns;
  final String descriptionText;
  final int cashCollectedCop4;
  final int nequiCollectedCop4;
  final Map<String, int> netUnitsByItemId;
  final bool hasPendingCost;

  const SaleSummary({
    required this.sale,
    required this.items,
    required this.returns,
    required this.descriptionText,
    required this.cashCollectedCop4,
    required this.nequiCollectedCop4,
    required this.netUnitsByItemId,
    required this.hasPendingCost,
  });

  SaleStatus get status => SaleStatus.fromDb(sale.status);
  SalePaymentMethod get paymentMethod =>
      SalePaymentMethod.fromDb(sale.paymentMethod);
  Money get grossTotal => Money.fromCop4(sale.grossTotalCop4);
  Money get returnedTotal => Money.fromCop4(sale.returnedTotalCop4);
  Money get netTotal => Money.fromCop4(sale.netTotalCop4);
  Money get cashCollected => Money.fromCop4(cashCollectedCop4);
  Money get nequiCollected => Money.fromCop4(nequiCollectedCop4);

  /// Remaining returnable quantity in milli-units for a given [SaleItem.id].
  Quantity remainingReturnableQty(String saleItemId) =>
      Quantity.fromMilli(netUnitsByItemId[saleItemId] ?? 0);
}
