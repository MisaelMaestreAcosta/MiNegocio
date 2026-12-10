import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:uuid/uuid.dart';

/// Persists offline WhatsApp custom jobs and product requests without touching sales until delivery (RN07 / CA06).
class OrdersRepository {
  OrdersRepository(this._db, this._salesRepository);

  final AppDatabase _db;
  final SalesRepository _salesRepository;
  static const Uuid _uuid = Uuid();

  /// Streams all persisted orders sorted with active due items first.
  Stream<List<OrderSummary>> watchOrders({OrderKind? orderKind}) {
    final query = _db.select(_db.orders);
    if (orderKind != null) {
      query.where((t) => t.orderKind.equals(orderKind.dbValue));
    }

    return query.watch().map((rows) {
      final list = rows.map(_mapRow).toList()
        ..sort((a, b) {
          final aActive = a.canDeliver ? 0 : 1;
          final bActive = b.canDeliver ? 0 : 1;
          if (aActive != bActive) return aActive.compareTo(bActive);

          if (a.canDeliver) {
            final dueCompare = _compareNullableAsc(a.dueDate, b.dueDate);
            if (dueCompare != 0) return dueCompare;
            return b.createdAt.compareTo(a.createdAt);
          }

          return b.updatedAt.compareTo(a.updatedAt);
        });
      return list;
    });
  }

  /// Streams how many WhatsApp custom jobs are currently pending or ready (separate from product requests).
  Stream<int> watchPendingCustomJobsCount() {
    return (_db.select(_db.orders)..where(
          (t) =>
              t.orderKind.equals(OrderKind.customJob.dbValue) &
              (t.status.equals(OrderStatus.pending.dbValue) |
                  t.status.equals(OrderStatus.ready.dbValue)),
        ))
        .watch()
        .map((rows) => rows.length);
  }

  /// Creates or updates an active order or product request without creating sales or cash movements.
  Future<String> saveOrder({
    String? existingId,
    String? operationKey,
    required OrderKind orderKind,
    String? customerName,
    String? contactRef,
    required String description,
    String? dueDate,
    int? agreedPriceCop4,
    String? notes,
  }) async {
    final trimmedDescription = description.trim();
    if (trimmedDescription.isEmpty) {
      throw ArgumentError.value(
        description,
        'description',
        'La descripción del encargo no puede estar vacía.',
      );
    }
    if (agreedPriceCop4 != null && agreedPriceCop4 < 0) {
      throw ArgumentError.value(
        agreedPriceCop4,
        'agreedPriceCop4',
        'El precio pactado no puede ser negativo.',
      );
    }

    final cleanCustomer = _emptyToNull(customerName);
    final cleanContact = _emptyToNull(contactRef);
    final cleanDueDate = _emptyToNull(dueDate);
    final cleanNotes = _emptyToNull(notes);
    final nowIso = DateTime.now().toUtc().toIso8601String();

    return _db.transaction(() async {
      if (existingId != null) {
        final existing = await (_db.select(
          _db.orders,
        )..where((t) => t.id.equals(existingId))).getSingleOrNull();
        if (existing == null) {
          throw StateError('No se encontró el encargo solicitado.');
        }
        final status = OrderStatus.fromDbValue(existing.status);
        if (status == OrderStatus.delivered ||
            status == OrderStatus.cancelled) {
          throw StateError(
            'Los encargos entregados o cancelados no se pueden editar.',
          );
        }

        await (_db.update(
          _db.orders,
        )..where((t) => t.id.equals(existingId))).write(
          OrdersCompanion(
            orderKind: Value(orderKind.dbValue),
            customerName: Value(cleanCustomer),
            contactRef: Value(cleanContact),
            description: Value(trimmedDescription),
            dueDate: Value(cleanDueDate),
            agreedPriceCop4: Value(agreedPriceCop4),
            notes: Value(cleanNotes),
            updatedAt: Value(nowIso),
          ),
        );
        return existingId;
      }

      final effectiveOpKey = _emptyToNull(operationKey) ?? _uuid.v7();
      final existingByOpKey =
          await (_db.select(_db.orders)
                ..where((t) => t.operationKey.equals(effectiveOpKey)))
              .getSingleOrNull();
      if (existingByOpKey != null) {
        return existingByOpKey.id;
      }

      final id = _uuid.v7();
      await _db
          .into(_db.orders)
          .insert(
            OrdersCompanion.insert(
              id: id,
              operationKey: effectiveOpKey,
              orderKind: orderKind.dbValue,
              customerName: Value(cleanCustomer),
              contactRef: Value(cleanContact),
              description: trimmedDescription,
              dueDate: Value(cleanDueDate),
              agreedPriceCop4: Value(agreedPriceCop4),
              status: Value(OrderStatus.pending.dbValue),
              notes: Value(cleanNotes),
              createdAt: nowIso,
              updatedAt: nowIso,
            ),
          );
      return id;
    });
  }

  /// Updates an order between non-delivery statuses (pending, ready, cancelled) without touching sales.
  Future<void> updateOrderStatus({
    required String orderId,
    required OrderStatus nextStatus,
  }) async {
    if (nextStatus == OrderStatus.delivered) {
      throw StateError(
        'Usa la acción de entregar y cobrar para marcar un encargo como entregado.',
      );
    }

    final nowIso = DateTime.now().toUtc().toIso8601String();
    await _db.transaction(() async {
      final existing = await (_db.select(
        _db.orders,
      )..where((t) => t.id.equals(orderId))).getSingleOrNull();
      if (existing == null) {
        throw StateError('No se encontró el encargo solicitado.');
      }
      final currentStatus = OrderStatus.fromDbValue(existing.status);
      if (currentStatus == OrderStatus.delivered ||
          existing.linkedSaleId != null) {
        throw StateError(
          'Un encargo ya entregado no puede cambiar de estado.',
        );
      }

      await (_db.update(
        _db.orders,
      )..where((t) => t.id.equals(orderId))).write(
        OrdersCompanion(
          status: Value(nextStatus.dbValue),
          updatedAt: Value(nowIso),
        ),
      );
    });
  }

  /// Idempotently delivers and collects payment for an order, creating at most one linked sale (CA06).
  Future<DeliverOrderResult> deliverAndChargeOrder({
    required String orderId,
    required String deliveryDate,
    int? finalPriceCop4,
    required SalePaymentMethod paymentMethod,
    int? cashReceivedCop4,
    int? cashPortionCop4,
    int? nequiPortionCop4,
    SaleClosureInclusion closureInclusion =
        SaleClosureInclusion.includedInDeclared,
    String? notes,
  }) async {
    return _db.transaction(() async {
      final order = await (_db.select(
        _db.orders,
      )..where((t) => t.id.equals(orderId))).getSingleOrNull();
      if (order == null) {
        throw StateError('No se encontró el encargo solicitado.');
      }

      final status = OrderStatus.fromDbValue(order.status);
      if (status == OrderStatus.cancelled) {
        throw StateError(
          'No se puede entregar ni cobrar un encargo cancelado.',
        );
      }

      if (status == OrderStatus.delivered || order.linkedSaleId != null) {
        final saleId = order.linkedSaleId;
        if (saleId == null) {
          throw StateError(
            'El encargo está marcado como entregado pero no tiene venta vinculada.',
          );
        }
        final linkedSale = await (_db.select(
          _db.sales,
        )..where((t) => t.id.equals(saleId))).getSingle();
        return DeliverOrderResult(
          orderId: order.id,
          saleId: linkedSale.id,
          receiptNumber: linkedSale.receiptNumber,
          wasAlreadyDelivered: true,
          grossTotalCop4: linkedSale.grossTotalCop4,
          cashReceivedCop4: linkedSale.cashReceivedCop4,
          changeGivenCop4: linkedSale.changeGivenCop4,
        );
      }

      final effectivePriceCop4 = finalPriceCop4 ?? order.agreedPriceCop4;
      if (effectivePriceCop4 == null || effectivePriceCop4 <= 0) {
        throw ArgumentError.value(
          effectivePriceCop4,
          'finalPriceCop4',
          'El valor cobrado debe ser mayor a cero.',
        );
      }

      final kind = OrderKind.fromDbValue(order.orderKind);
      final prefix = kind == OrderKind.productRequest
          ? 'Solicitud'
          : 'Encargo';
      final itemName = '$prefix: ${order.description.trim()}';

      final saleResult = await _salesRepository.recordSale(
        operationKey: 'order-delivery-${order.id}',
        saleDate: deliveryDate,
        lines: [
          SaleLineDraft(
            lineType: SaleLineType.service,
            serviceId: null,
            itemName: itemName,
            quantityMilli: Quantity.scale,
            unitPriceCop4: effectivePriceCop4,
          ),
        ],
        paymentMethod: paymentMethod,
        cashReceivedCop4: cashReceivedCop4,
        cashPortionCop4: cashPortionCop4,
        nequiPortionCop4: nequiPortionCop4,
        closureInclusion: closureInclusion,
        notes: _buildDeliveryNotes(order, notes),
      );

      final nowIso = DateTime.now().toUtc().toIso8601String();
      await (_db.update(
        _db.orders,
      )..where((t) => t.id.equals(order.id))).write(
        OrdersCompanion(
          status: Value(OrderStatus.delivered.dbValue),
          agreedPriceCop4: Value(effectivePriceCop4),
          linkedSaleId: Value(saleResult.saleId),
          updatedAt: Value(nowIso),
        ),
      );

      return DeliverOrderResult(
        orderId: order.id,
        saleId: saleResult.saleId,
        receiptNumber: saleResult.receiptNumber,
        wasAlreadyDelivered: saleResult.wasDuplicate,
        grossTotalCop4: saleResult.grossTotalCop4,
        cashReceivedCop4: saleResult.cashReceivedCop4,
        changeGivenCop4: saleResult.changeGivenCop4,
      );
    });
  }

  OrderSummary _mapRow(Order row) {
    return OrderSummary(
      id: row.id,
      operationKey: row.operationKey,
      orderKind: OrderKind.fromDbValue(row.orderKind),
      customerName: row.customerName,
      contactRef: row.contactRef,
      description: row.description,
      dueDate: row.dueDate,
      agreedPriceCop4: row.agreedPriceCop4,
      status: OrderStatus.fromDbValue(row.status),
      linkedSaleId: row.linkedSaleId,
      notes: row.notes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  int _compareNullableAsc(String? a, String? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  String? _buildDeliveryNotes(Order order, String? customNotes) {
    final parts = <String>[];
    if (order.customerName != null && order.customerName!.trim().isNotEmpty) {
      parts.add('Cliente: ${order.customerName!.trim()}');
    }
    if (order.contactRef != null && order.contactRef!.trim().isNotEmpty) {
      parts.add('Contacto: ${order.contactRef!.trim()}');
    }
    final trimmedCustom = _emptyToNull(customNotes);
    if (trimmedCustom != null) {
      parts.add(trimmedCustom);
    }
    if (parts.isEmpty) return null;
    return parts.join(' · ');
  }

  String? _emptyToNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
