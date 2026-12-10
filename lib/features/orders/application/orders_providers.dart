import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/orders/data/orders_repository.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';

/// Provides the repository for offline WhatsApp orders and product requests.
final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final salesRepository = ref.watch(salesRepositoryProvider);
  return OrdersRepository(db, salesRepository);
});

/// Selected tab on the Orders screen (`CUSTOM_JOB` vs `PRODUCT_REQUEST`).
final ordersTabProvider = StateProvider<OrderKind>(
  (ref) => OrderKind.customJob,
);

/// Selected status filter on the Orders screen.
final ordersStatusFilterProvider = StateProvider<OrderStatusFilter>(
  (ref) => OrderStatusFilter.all,
);

/// Search query entered on the Orders screen.
final ordersSearchQueryProvider = StateProvider<String>((ref) => '');

/// Streams all orders and customer product requests from SQLite.
final allOrdersProvider = StreamProvider<List<OrderSummary>>((ref) {
  return ref.watch(ordersRepositoryProvider).watchOrders();
});

/// Streams how many WhatsApp custom jobs are pending or ready for delivery.
final pendingOrdersCountProvider = StreamProvider<int>((ref) {
  return ref.watch(ordersRepositoryProvider).watchPendingCustomJobsCount();
});

/// Derives the visible orders list filtered by active tab, status chip, and search query.
final filteredOrdersProvider = Provider<AsyncValue<List<OrderSummary>>>((ref) {
  final ordersAsync = ref.watch(allOrdersProvider);
  final activeTab = ref.watch(ordersTabProvider);
  final statusFilter = ref.watch(ordersStatusFilterProvider);
  final query = ref.watch(ordersSearchQueryProvider).trim().toLowerCase();

  return ordersAsync.whenData((orders) {
    return orders.where((order) {
      if (order.orderKind != activeTab) return false;
      if (!statusFilter.matches(order.status)) return false;
      if (query.isEmpty) return true;

      final haystack = [
        order.description,
        order.customerName ?? '',
        order.contactRef ?? '',
        order.notes ?? '',
      ].join(' ').toLowerCase();
      return haystack.contains(query);
    }).toList();
  });
});
