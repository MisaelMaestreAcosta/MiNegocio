import 'package:mi_negocio/core/money/money.dart';

/// Classification of an offline order or customer replenishment request (RN07).
enum OrderKind {
  customJob('CUSTOM_JOB', 'Encargo de trabajo'),
  productRequest('PRODUCT_REQUEST', 'Solicitud de surtido');

  const OrderKind(this.dbValue, this.labelEs);

  final String dbValue;
  final String labelEs;

  /// Parses the persisted database string into an [OrderKind].
  static OrderKind fromDbValue(String value) {
    return OrderKind.values.firstWhere(
      (kind) => kind.dbValue == value,
      orElse: () => OrderKind.customJob,
    );
  }
}

/// Lifecycle state for an order or customer request.
enum OrderStatus {
  pending('PENDING', 'Pendiente'),
  ready('READY', 'Listo'),
  delivered('DELIVERED', 'Entregado'),
  cancelled('CANCELLED', 'Cancelado');

  const OrderStatus(this.dbValue, this.labelEs);

  final String dbValue;
  final String labelEs;

  /// Parses the persisted database string into an [OrderStatus].
  static OrderStatus fromDbValue(String value) {
    return OrderStatus.values.firstWhere(
      (status) => status.dbValue == value,
      orElse: () => OrderStatus.pending,
    );
  }
}

/// Filter options shown in the Orders screen.
enum OrderStatusFilter {
  all('Todos'),
  pending('Pendientes'),
  ready('Listos'),
  delivered('Entregados'),
  cancelled('Cancelados');

  const OrderStatusFilter(this.labelEs);

  final String labelEs;

  /// Checks whether [status] satisfies this filter.
  bool matches(OrderStatus status) {
    return switch (this) {
      OrderStatusFilter.all => true,
      OrderStatusFilter.pending => status == OrderStatus.pending,
      OrderStatusFilter.ready => status == OrderStatus.ready,
      OrderStatusFilter.delivered => status == OrderStatus.delivered,
      OrderStatusFilter.cancelled => status == OrderStatus.cancelled,
    };
  }
}

/// Read model representing a WhatsApp custom job or product request.
class OrderSummary {
  const OrderSummary({
    required this.id,
    required this.operationKey,
    required this.orderKind,
    this.customerName,
    this.contactRef,
    required this.description,
    this.dueDate,
    this.agreedPriceCop4,
    required this.status,
    this.linkedSaleId,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String operationKey;
  final OrderKind orderKind;
  final String? customerName;
  final String? contactRef;
  final String description;
  final String? dueDate;
  final int? agreedPriceCop4;
  final OrderStatus status;
  final String? linkedSaleId;
  final String? notes;
  final String createdAt;
  final String updatedAt;

  bool get isCustomJob => orderKind == OrderKind.customJob;
  bool get isProductRequest => orderKind == OrderKind.productRequest;

  /// Only pending and ready orders can be edited or delivered.
  bool get isEditable =>
      status == OrderStatus.pending || status == OrderStatus.ready;

  bool get canDeliver =>
      status == OrderStatus.pending || status == OrderStatus.ready;

  /// Returns true when an active order is scheduled for [todayIso].
  bool isDueToday(String todayIso) => canDeliver && dueDate == todayIso;

  /// Returns true when an active order's due date precedes [todayIso].
  bool isOverdue(String todayIso) =>
      canDeliver && dueDate != null && dueDate!.compareTo(todayIso) < 0;

  /// Formats [agreedPriceCop4] in COP or returns `'Por definir'` when unset.
  String formatAgreedPrice() {
    final price = agreedPriceCop4;
    if (price == null) return 'Por definir';
    return Money.fromCop4(price).formatCop();
  }
}

/// Result returned when delivering and collecting payment for an order (CA06).
class DeliverOrderResult {
  const DeliverOrderResult({
    required this.orderId,
    required this.saleId,
    required this.receiptNumber,
    required this.wasAlreadyDelivered,
    required this.grossTotalCop4,
    required this.cashReceivedCop4,
    required this.changeGivenCop4,
  });

  final String orderId;
  final String saleId;
  final String receiptNumber;
  final bool wasAlreadyDelivered;
  final int grossTotalCop4;
  final int? cashReceivedCop4;
  final int changeGivenCop4;
}
