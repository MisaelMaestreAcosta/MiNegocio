import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/application/daily_closure_providers.dart';
import 'package:mi_negocio/features/daily_closure/presentation/daily_closure_banner.dart';
import 'package:mi_negocio/features/daily_closure/presentation/daily_closure_dialog.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:mi_negocio/features/sales/presentation/new_sale_dialog.dart';
import 'package:mi_negocio/features/sales/presentation/sale_return_dialog.dart';
import 'package:mi_negocio/features/sales/presentation/services_dialog.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Counter sales, services and returns screen aligned with the Figma prototype.
class SalesPage extends ConsumerWidget {
  const SalesPage({super.key});

  Future<void> _openNewSale(
    BuildContext context,
    String saleDate,
  ) async {
    await showDialog<RecordSaleResult>(
      context: context,
      barrierDismissible: false,
      builder: (_) => NewSaleDialog(saleDate: saleDate),
    );
  }

  Future<void> _openReturnDialog(
    BuildContext context,
    SaleSummary summary,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<RecordReturnResult>(
      context: context,
      builder: (_) => SaleReturnDialog(saleSummary: summary),
    );
    if (result != null && context.mounted) {
      final msg = result.wasDuplicate
          ? 'La devolución ya había sido registrada.'
          : 'Devolución registrada por ${Money.fromCop4(result.refundAmountCop4).formatCop()}.';
      messenger.showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _showSaleDetail(BuildContext context, SaleSummary summary) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Comprobante ${summary.sale.receiptNumber}'),
        content: SizedBox(
          width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Fecha: ${summary.sale.saleDate} · Medio: ${_paymentLabel(summary.paymentMethod)}',
              ),
              const Divider(height: 20),
              for (final item in summary.items)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.itemNameSnapshot),
                  subtitle: Text(
                    'Vendidas: ${Quantity.fromMilli(item.quantityMilli).format()} · Netas: ${summary.remainingReturnableQty(item.id).format()} · Precio: ${Money.fromCop4(item.unitPriceCop4).formatCop()}',
                  ),
                  trailing: Text(
                    Money.fromCop4(item.lineSubtotalCop4).formatCop(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              if (summary.returns.isNotEmpty) ...[
                const Divider(height: 20),
                const Text(
                  'Devoluciones registradas:',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                for (final ret in summary.returns)
                  Text(
                    '• ${ret.header.returnDate}: -${Money.fromCop4(ret.header.refundAmountCop4).formatCop()} (${ret.header.reason})',
                  ),
              ],
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total bruto: ${summary.grossTotal.formatCop()}'),
                  Text(
                    'Total neto: ${summary.netTotal.formatCop()}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedDate = ref.watch(selectedSalesDateProvider);
    final salesAsync = ref.watch(salesForSelectedDateProvider);
    final reconciliationAsync = ref.watch(
      dailyReconciliationProvider(selectedDate),
    );
    final reconciliation = reconciliationAsync.valueOrNull;

    final sales = salesAsync.valueOrNull ?? const <SaleSummary>[];
    final totalNetCop4 = sales.fold<int>(
      0,
      (sum, s) => sum + s.sale.netTotalCop4,
    );
    final totalCashCop4 = sales.fold<int>(
      0,
      (sum, s) => sum + s.cashCollectedCop4,
    );
    final totalNequiCop4 = sales.fold<int>(
      0,
      (sum, s) => sum + s.nequiCollectedCop4,
    );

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
                    l10n.navSales,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.salesSubtitle,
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
                    onPressed: reconciliation == null
                        ? null
                        : () {
                            showDialog<bool>(
                              context: context,
                              builder: (_) => DailyClosureDialog(
                                businessDate: selectedDate,
                                initialReconciliation: reconciliation,
                              ),
                            );
                          },
                    icon: const Icon(Icons.task_alt_outlined, size: 18),
                    label: Text(
                      reconciliation?.currentClosure == null
                          ? l10n.actionCloseDay
                          : l10n.actionReopenClosure,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog<void>(
                        context: context,
                        builder: (_) => const ServicesDialog(),
                      );
                    },
                    icon: const Icon(Icons.print_outlined, size: 18),
                    label: Text(l10n.actionServicesCatalog),
                  ),
                  FilledButton.icon(
                    onPressed: () => _openNewSale(context, selectedDate),
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    iconAlignment: IconAlignment.end,
                    label: Text(l10n.newSaleAction),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),

          // 3 KPI cards matching Figma
          LayoutBuilder(
            builder: (context, constraints) {
              final cards = [
                _SalesKpiCard(
                  label: l10n.kpiTodaySales,
                  value: Money.fromCop4(totalNetCop4).formatCop(),
                ),
                _SalesKpiCard(
                  label: l10n.kpiCashSales,
                  value: Money.fromCop4(totalCashCop4).formatCop(),
                ),
                _SalesKpiCard(
                  label: l10n.kpiNequiSales,
                  value: Money.fromCop4(totalNequiCop4).formatCop(),
                ),
              ];

              if (constraints.maxWidth >= 700) {
                return Row(
                  children: [
                    Expanded(child: cards[0]),
                    const SizedBox(width: 16),
                    Expanded(child: cards[1]),
                    const SizedBox(width: 16),
                    Expanded(child: cards[2]),
                  ],
                );
              }
              return Column(
                children: [
                  cards[0],
                  const SizedBox(height: 12),
                  cards[1],
                  const SizedBox(height: 12),
                  cards[2],
                ],
              );
            },
          ),
          if (reconciliation != null) ...[
            const SizedBox(height: 18),
            DailyClosureBanner(reconciliation: reconciliation),
          ],
          const SizedBox(height: 22),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.salesTableTitle,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sales.length == 1
                                ? '1 venta registrada · $selectedDate'
                                : '${sales.length} ventas registradas · $selectedDate',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final initial =
                              DateTime.tryParse(selectedDate) ?? DateTime.now();
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: initial,
                            firstDate: DateTime(2024),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) {
                            final y = picked.year.toString().padLeft(4, '0');
                            final m = picked.month.toString().padLeft(2, '0');
                            final d = picked.day.toString().padLeft(2, '0');
                            ref.read(selectedSalesDateProvider.notifier).state =
                                '$y-$m-$d';
                          }
                        },
                        icon: const Icon(Icons.calendar_today_outlined, size: 16),
                        label: Text(selectedDate),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  salesAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(28),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (err, _) => Text('Error al cargar ventas: $err'),
                    data: (rows) {
                      if (rows.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          child: Center(
                            child: Text(
                              l10n.emptySalesMessage,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                          ),
                        );
                      }

                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowColor: WidgetStatePropertyAll(
                            isDark
                                ? AppColors.darkCanvas
                                : const Color(0xFFF1F5F9),
                          ),
                          columns: [
                            DataColumn(label: Text(l10n.colTime)),
                            DataColumn(label: Text(l10n.colReceipt)),
                            DataColumn(label: Text(l10n.colDescription)),
                            DataColumn(label: Text(l10n.colPayment)),
                            DataColumn(label: Text(l10n.colStatus)),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colTotal),
                            ),
                            DataColumn(label: Text(l10n.colActions)),
                          ],
                          rows: [
                            for (final item in rows)
                              DataRow(
                                cells: [
                                  DataCell(
                                    Text(_formatTime(item.sale.saleTimestamp)),
                                  ),
                                  DataCell(
                                    Text(
                                      item.sale.receiptNumber,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(item.descriptionText)),
                                  DataCell(
                                    Text(_paymentLabel(item.paymentMethod)),
                                  ),
                                  DataCell(Text(_statusLabel(item.status))),
                                  DataCell(
                                    Text(
                                      item.netTotal.formatCop(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    PopupMenuButton<String>(
                                      onSelected: (action) {
                                        if (action == 'detail') {
                                          _showSaleDetail(context, item);
                                        } else if (action == 'return') {
                                          _openReturnDialog(context, item);
                                        }
                                      },
                                      itemBuilder: (_) => [
                                        PopupMenuItem(
                                          value: 'detail',
                                          child: Text(l10n.actionViewDetail),
                                        ),
                                        if (item.status !=
                                            SaleStatus.fullyReturned)
                                          PopupMenuItem(
                                            value: 'return',
                                            child: Text(
                                              l10n.actionReturnOrExchange,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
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

  static String _formatTime(String isoTimestamp) {
    final dt = DateTime.tryParse(isoTimestamp);
    if (dt == null) return '—';
    return DateFormat('HH:mm').format(dt.toLocal());
  }

  static String _paymentLabel(SalePaymentMethod method) {
    return switch (method) {
      SalePaymentMethod.cash => 'Efectivo',
      SalePaymentMethod.nequi => 'Nequi',
      SalePaymentMethod.mixed => 'Mixto',
    };
  }

  static String _statusLabel(SaleStatus status) {
    return switch (status) {
      SaleStatus.confirmed => 'Confirmada',
      SaleStatus.partiallyReturned => 'Dev. parcial',
      SaleStatus.fullyReturned => 'Devuelta',
      SaleStatus.voided => 'Anulada',
    };
  }
}

class _SalesKpiCard extends StatelessWidget {
  final String label;
  final String value;

  const _SalesKpiCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
