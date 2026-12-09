import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/orders/application/orders_providers.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/orders/presentation/deliver_order_dialog.dart';
import 'package:mi_negocio/features/orders/presentation/order_form_dialog.dart';
import 'package:mi_negocio/features/purchases/application/purchases_providers.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Offline WhatsApp custom jobs and customer product requests workspace (RN07 / CA06).
class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  Future<void> _openForm(
    BuildContext context, {
    required OrderKind initialKind,
    OrderSummary? existingOrder,
  }) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => OrderFormDialog(
        initialKind: initialKind,
        existingOrder: existingOrder,
      ),
    );
  }

  Future<void> _deliverOrder(
    BuildContext context,
    OrderSummary order,
  ) async {
    final result = await showDialog<DeliverOrderResult>(
      context: context,
      builder: (_) => DeliverOrderDialog(order: order),
    );
    if (result != null && context.mounted) {
      final msg = result.wasAlreadyDelivered
          ? 'El encargo ya estaba entregado (${result.receiptNumber}).'
          : 'Entrega cobrada y registrada en venta ${result.receiptNumber}.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _sendToShoppingList(
    BuildContext context,
    WidgetRef ref,
    OrderSummary order,
  ) async {
    final customerInfo = order.customerName != null
        ? ' · Cliente: ${order.customerName}'
        : '';
    await ref
        .read(purchasesRepositoryProvider)
        .addShoppingListItem(
          customItemName: order.description,
          plannedQtyMilli: Quantity.scale,
          estimatedLineCostCop4: 0,
          notes: 'Solicitud de surtido$customerInfo',
        );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Agregado a la lista de compras por surtir.'),
          action: SnackBarAction(
            label: 'Ver lista',
            onPressed: () {
              ref.read(purchasesTabProvider.notifier).state = 2;
              context.go('/purchases');
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final activeTab = ref.watch(ordersTabProvider);
    final statusFilter = ref.watch(ordersStatusFilterProvider);
    final allOrders =
        ref.watch(allOrdersProvider).valueOrNull ?? const <OrderSummary>[];
    final filteredAsync = ref.watch(filteredOrdersProvider);
    final todayIso = formatIsoDate(DateTime.now());

    final jobs = allOrders.where((o) => o.isCustomJob).toList();
    final requests = allOrders.where((o) => o.isProductRequest).toList();

    final pendingJobsCount = jobs
        .where((o) => o.status == OrderStatus.pending)
        .length;
    final readyJobsCount = jobs
        .where((o) => o.status == OrderStatus.ready)
        .length;
    final dueTodayOrOverdueCount = jobs
        .where((o) => o.isDueToday(todayIso) || o.isOverdue(todayIso))
        .length;
    final activeRequestsCount = requests.where((o) => o.canDeliver).length;
    final deliveredRequestsCount = requests
        .where((o) => o.status == OrderStatus.delivered)
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.navOrders,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.ordersSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openForm(
                      context,
                      initialKind: OrderKind.productRequest,
                    ),
                    icon: const Icon(Icons.playlist_add_outlined, size: 18),
                    label: Text(l10n.actionNewProductRequest),
                  ),
                  FilledButton.icon(
                    onPressed: () => _openForm(
                      context,
                      initialKind: OrderKind.customJob,
                    ),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.actionNewOrder),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          SegmentedButton<OrderKind>(
            segments: [
              ButtonSegment<OrderKind>(
                value: OrderKind.customJob,
                icon: const Icon(Icons.print_outlined, size: 18),
                label: Text(
                  '${l10n.ordersTabCustomJobs} (${pendingJobsCount + readyJobsCount})',
                ),
              ),
              ButtonSegment<OrderKind>(
                value: OrderKind.productRequest,
                icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                label: Text(
                  '${l10n.ordersTabProductRequests} ($activeRequestsCount)',
                ),
              ),
            ],
            selected: {activeTab},
            onSelectionChanged: (selection) {
              ref.read(ordersTabProvider.notifier).state = selection.first;
            },
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final cards = activeTab == OrderKind.customJob
                  ? [
                      _OrderKpiCard(
                        title: l10n.kpiPendingOrders,
                        value: '$pendingJobsCount',
                        subtitle: 'En preparación o por confirmar',
                      ),
                      _OrderKpiCard(
                        title: l10n.kpiReadyOrders,
                        value: '$readyJobsCount',
                        subtitle: 'Pendientes de retiro y cobro',
                        highlightColor: AppColors.localOnlineDot,
                      ),
                      _OrderKpiCard(
                        title: l10n.kpiDueTodayOrders,
                        value: '$dueTodayOrOverdueCount',
                        subtitle: 'Fecha para hoy o vencidos',
                        highlightColor: dueTodayOrOverdueCount > 0
                            ? AppColors.practiceDot
                            : null,
                      ),
                    ]
                  : [
                      _OrderKpiCard(
                        title: l10n.kpiActiveRequests,
                        value: '$activeRequestsCount',
                        subtitle: 'Separadas de encargos de trabajo',
                      ),
                      _OrderKpiCard(
                        title: l10n.kpiReadyOrders,
                        value:
                            '${requests.where((o) => o.status == OrderStatus.ready).length}',
                        subtitle: 'Surtido listo para avisar al cliente',
                        highlightColor: AppColors.localOnlineDot,
                      ),
                      _OrderKpiCard(
                        title: 'Entregadas',
                        value: '$deliveredRequestsCount',
                        subtitle: 'Convertidas en venta del mostrador',
                      ),
                    ];

              if (constraints.maxWidth >= 760) {
                return Row(
                  children: [
                    for (var i = 0; i < cards.length; i++) ...[
                      Expanded(child: cards[i]),
                      if (i < cards.length - 1) const SizedBox(width: 14),
                    ],
                  ],
                );
              }
              return Column(
                children: [
                  for (var i = 0; i < cards.length; i++) ...[
                    cards[i],
                    if (i < cards.length - 1) const SizedBox(height: 12),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: 320,
                        child: TextField(
                          onChanged: (value) {
                            ref
                                    .read(ordersSearchQueryProvider.notifier)
                                    .state =
                                value;
                          },
                          decoration: InputDecoration(
                            hintText: l10n.ordersSearchHint,
                            prefixIcon: const Icon(Icons.search, size: 18),
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final filter in OrderStatusFilter.values)
                            ChoiceChip(
                              label: Text(filter.labelEs),
                              selected: statusFilter == filter,
                              onSelected: (_) {
                                ref
                                        .read(
                                          ordersStatusFilterProvider.notifier,
                                        )
                                        .state =
                                    filter;
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 16),
                  filteredAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, _) => Text('Error: $error'),
                    data: (items) {
                      if (items.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: Text(
                            activeTab == OrderKind.customJob
                                ? l10n.emptyOrdersMessage
                                : l10n.emptyRequestsMessage,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: [
                          for (var i = 0; i < items.length; i++) ...[
                            if (i > 0) const Divider(height: 20),
                            _OrderRow(
                              order: items[i],
                              todayIso: todayIso,
                              onEdit: () => _openForm(
                                context,
                                initialKind: items[i].orderKind,
                                existingOrder: items[i],
                              ),
                              onDeliver: () =>
                                  _deliverOrder(context, items[i]),
                              onMarkReady: () => ref
                                  .read(ordersRepositoryProvider)
                                  .updateOrderStatus(
                                    orderId: items[i].id,
                                    nextStatus: OrderStatus.ready,
                                  ),
                              onReopenPending: () => ref
                                  .read(ordersRepositoryProvider)
                                  .updateOrderStatus(
                                    orderId: items[i].id,
                                    nextStatus: OrderStatus.pending,
                                  ),
                              onCancel: () => ref
                                  .read(ordersRepositoryProvider)
                                  .updateOrderStatus(
                                    orderId: items[i].id,
                                    nextStatus: OrderStatus.cancelled,
                                  ),
                              onSendToShoppingList: items[i].isProductRequest
                                  ? () => _sendToShoppingList(
                                      context,
                                      ref,
                                      items[i],
                                    )
                                  : null,
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({
    required this.order,
    required this.todayIso,
    required this.onEdit,
    required this.onDeliver,
    required this.onMarkReady,
    required this.onReopenPending,
    required this.onCancel,
    this.onSendToShoppingList,
  });

  final OrderSummary order;
  final String todayIso;
  final VoidCallback onEdit;
  final VoidCallback onDeliver;
  final VoidCallback onMarkReady;
  final VoidCallback onReopenPending;
  final VoidCallback onCancel;
  final VoidCallback? onSendToShoppingList;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final isOverdue = order.isOverdue(todayIso);
    final isDueToday = order.isDueToday(todayIso);

    final (statusBg, statusFg) = switch (order.status) {
      OrderStatus.pending => (
        AppColors.warningSurface,
        AppColors.warningText,
      ),
      OrderStatus.ready => (
        const Color(0xFFDCFCE7),
        const Color(0xFF166534),
      ),
      OrderStatus.delivered => (
        AppColors.primarySoft,
        AppColors.primary,
      ),
      OrderStatus.cancelled => (
        theme.colorScheme.surfaceContainerHighest,
        secondaryColor,
      ),
    };

    final metaParts = <String>[
      if (order.customerName != null) order.customerName!,
      if (order.contactRef != null) order.contactRef!,
      if (order.dueDate != null) 'Entrega: ${order.dueDate}',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.start,
          spacing: 12,
          runSpacing: 8,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          order.status.labelEs,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: statusFg,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (isOverdue)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Vencido',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onErrorContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      else if (isDueToday)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.warningSurface,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Para hoy',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.warningText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      Text(
                        order.description,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (metaParts.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      metaParts.join(' · '),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondaryColor,
                      ),
                    ),
                  ],
                  if (order.notes != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      order.notes!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  order.formatAgreedPrice(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (order.linkedSaleId != null)
                  Text(
                    'Venta vinculada',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.localOnlineDot,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (order.canDeliver) ...[
              FilledButton.tonalIcon(
                onPressed: onDeliver,
                icon: const Icon(Icons.point_of_sale_outlined, size: 17),
                label: Text(l10n.actionDeliverAndCharge),
              ),
              if (order.status == OrderStatus.pending)
                OutlinedButton.icon(
                  onPressed: onMarkReady,
                  icon: const Icon(Icons.done_all, size: 17),
                  label: Text(l10n.actionMarkReady),
                ),
              if (order.status == OrderStatus.ready)
                OutlinedButton.icon(
                  onPressed: onReopenPending,
                  icon: const Icon(Icons.undo, size: 17),
                  label: Text(l10n.actionReopenOrder),
                ),
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 17),
                label: const Text('Editar'),
              ),
              if (onSendToShoppingList != null)
                OutlinedButton.icon(
                  onPressed: onSendToShoppingList,
                  icon: const Icon(Icons.add_shopping_cart, size: 17),
                  label: Text(l10n.actionSendToShoppingList),
                ),
              TextButton(
                onPressed: onCancel,
                child: Text(l10n.actionCancelOrder),
              ),
            ] else if (order.status == OrderStatus.cancelled) ...[
              OutlinedButton.icon(
                onPressed: onReopenPending,
                icon: const Icon(Icons.refresh, size: 17),
                label: Text(l10n.actionReopenOrder),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _OrderKpiCard extends StatelessWidget {
  const _OrderKpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    this.highlightColor,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: highlightColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
