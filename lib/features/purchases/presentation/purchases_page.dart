import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/purchases/application/purchases_providers.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';
import 'package:mi_negocio/features/purchases/presentation/purchase_form_dialog.dart';
import 'package:mi_negocio/features/purchases/presentation/shopping_list_item_dialog.dart';
import 'package:mi_negocio/features/purchases/presentation/supplier_form_dialog.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Purchases, suppliers and planned shopping list screen aligned with the Figma prototype.
class PurchasesPage extends ConsumerStatefulWidget {
  const PurchasesPage({super.key});

  @override
  ConsumerState<PurchasesPage> createState() => _PurchasesPageState();
}

class _PurchasesPageState extends ConsumerState<PurchasesPage> {
  final _budgetCtrl = TextEditingController();

  @override
  void dispose() {
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _openPurchaseForm({
    List<PurchaseLineDraft> initialLines = const [],
    List<String> shoppingListItemIds = const [],
  }) async {
    final result = await showDialog<RecordPurchaseResult>(
      context: context,
      builder: (_) => PurchaseFormDialog(
        initialLines: initialLines,
        shoppingListItemIds: shoppingListItemIds,
      ),
    );
    if (result != null && mounted) {
      final msg = result.wasDuplicate
          ? 'La compra ya había sido registrada previamente.'
          : 'Compra confirmada: ingresaron ${Quantity.fromMilli(result.totalBaseUnitsMilli).format()} unidades por ${Money.fromCop4(result.totalCop4).formatCop()}.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _openSupplierForm({SupplierSummary? existing}) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => SupplierFormDialog(existing: existing?.supplier),
    );
  }

  Future<void> _confirmDeactivateSupplier(SupplierSummary summary) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Desactivar proveedor'),
        content: Text(
          '¿Deseas desactivar a "${summary.supplier.name}"? Su historial de compras permanecerá intacto.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Desactivar'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref
          .read(purchasesRepositoryProvider)
          .deactivateSupplier(summary.supplier.id);
    }
  }

  Future<void> _showPurchaseDetail(PurchaseSummary summary) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Detalle de compra · ${summary.purchase.purchaseDate}',
        ),
        content: SizedBox(
          width: 560,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Proveedor: ${summary.supplierName ?? 'Sin especificar'} · Medio: ${_paymentLabel(summary.paymentMethod)}',
              ),
              if (summary.purchase.invoiceRef != null)
                Text('Referencia: ${summary.purchase.invoiceRef}'),
              const Divider(height: 20),
              for (final line in summary.items)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(line.productName),
                  subtitle: Text(
                    '${Quantity.fromMilli(line.item.presentationQtyMilli).format()} ${line.item.presentationNameSnapshot ?? line.baseUnit} → ${Quantity.fromMilli(line.item.totalBaseUnitsMilli).format()} ${line.baseUnit} · Costo/u: ${Money.fromCop4(line.item.computedUnitCostCop4).formatCop()}',
                  ),
                  trailing: Text(
                    Money.fromCop4(line.item.lineCostCop4).formatCop(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Adicionales: ${Money.fromCop4(summary.purchase.additionalCostsCop4).formatCop()}',
                  ),
                  Text(
                    'Total: ${summary.total.formatCop()}',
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedTab = ref.watch(purchasesTabProvider);

    final subtitle = switch (selectedTab) {
      0 => l10n.purchasesSubtitle,
      1 => l10n.suppliersSubtitle,
      _ => l10n.shoppingListSubtitle,
    };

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
                    l10n.navPurchases,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
              if (selectedTab == 0)
                FilledButton.icon(
                  onPressed: () => _openPurchaseForm(),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.actionRegisterPurchase),
                )
              else if (selectedTab == 1)
                FilledButton.icon(
                  onPressed: () => _openSupplierForm(),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.actionNewSupplier),
                )
              else
                Wrap(
                  spacing: 10,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final count = await ref
                            .read(purchasesRepositoryProvider)
                            .suggestLowStockItems();
                        if (!mounted) return;
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              count == 0
                                  ? 'No hay productos faltantes nuevos para sugerir.'
                                  : 'Se agregaron $count productos por debajo del mínimo.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                      label: Text(l10n.actionSuggestLowStock),
                    ),
                    FilledButton.icon(
                      onPressed: () {
                        showDialog<bool>(
                          context: context,
                          builder: (_) => const ShoppingListItemDialog(),
                        );
                      },
                      icon: const Icon(Icons.add, size: 18),
                      label: Text(l10n.actionAddToShoppingList),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Figma-inspired pill switcher container
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TabPill(
                    label: l10n.purchasesTabPurchases,
                    selected: selectedTab == 0,
                    onTap: () =>
                        ref.read(purchasesTabProvider.notifier).state = 0,
                  ),
                  _TabPill(
                    label: l10n.purchasesTabSuppliers,
                    selected: selectedTab == 1,
                    onTap: () =>
                        ref.read(purchasesTabProvider.notifier).state = 1,
                  ),
                  _TabPill(
                    label: l10n.purchasesTabShoppingList,
                    selected: selectedTab == 2,
                    onTap: () =>
                        ref.read(purchasesTabProvider.notifier).state = 2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          if (selectedTab == 0)
            _buildPurchasesTab(context, l10n)
          else if (selectedTab == 1)
            _buildSuppliersTab(context, l10n)
          else
            _buildShoppingListTab(context, l10n),
        ],
      ),
    );
  }

  Widget _buildPurchasesTab(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final purchasesAsync = ref.watch(purchaseSummariesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.latestPurchasesTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.latestPurchasesHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                purchasesAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(28),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (err, _) => Text('Error al cargar compras: $err'),
                  data: (rows) {
                    if (rows.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: Text(
                            l10n.emptyPurchasesMessage,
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
                          DataColumn(label: Text(l10n.colDate)),
                          DataColumn(label: Text(l10n.colSupplier)),
                          DataColumn(label: Text(l10n.colReceivedMerchandise)),
                          DataColumn(numeric: true, label: Text(l10n.colUnits)),
                          DataColumn(label: Text(l10n.colPayment)),
                          DataColumn(numeric: true, label: Text(l10n.colTotal)),
                        ],
                        rows: [
                          for (final item in rows)
                            DataRow(
                              onSelectChanged: (_) =>
                                  _showPurchaseDetail(item),
                              cells: [
                                DataCell(Text(item.purchase.purchaseDate)),
                                DataCell(
                                  Text(item.supplierName ?? 'Sin especificar'),
                                ),
                                DataCell(Text(item.itemsSummaryText)),
                                DataCell(Text(item.totalBaseUnits.format())),
                                DataCell(
                                  Text(_paymentLabel(item.paymentMethod)),
                                ),
                                DataCell(
                                  Text(
                                    item.total.formatCop(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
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
        const SizedBox(height: 16),
        TextButton.icon(
          onPressed: () => context.go('/inventory'),
          icon: const Icon(Icons.arrow_forward, size: 16),
          iconAlignment: IconAlignment.end,
          label: Text(l10n.consultInventoryLink),
        ),
      ],
    );
  }

  Widget _buildSuppliersTab(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final suppliersAsync = ref.watch(supplierSummariesProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: suppliersAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(28),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (err, _) => Text('Error al cargar proveedores: $err'),
          data: (rows) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.purchasesTabSuppliers,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  rows.length == 1
                      ? '1 proveedor registrado'
                      : '${rows.length} proveedores registrados',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                if (rows.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Center(child: Text(l10n.emptySuppliersMessage)),
                  )
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: WidgetStatePropertyAll(
                        isDark ? AppColors.darkCanvas : const Color(0xFFF1F5F9),
                      ),
                      columns: [
                        DataColumn(label: Text(l10n.colSupplierName)),
                        DataColumn(label: Text(l10n.colProductLine)),
                        DataColumn(label: Text(l10n.colContact)),
                        DataColumn(label: Text(l10n.colLastPurchase)),
                        DataColumn(label: Text(l10n.colActions)),
                      ],
                      rows: [
                        for (final row in rows)
                          DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  row.supplier.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              DataCell(Text(row.supplier.productLine ?? '—')),
                              DataCell(
                                Text(
                                  [
                                    if (row.supplier.contactName != null)
                                      row.supplier.contactName!,
                                    if (row.supplier.phone != null)
                                      row.supplier.phone!,
                                  ].join(' · ').ifEmpty('—'),
                                ),
                              ),
                              DataCell(Text(row.lastPurchaseDate ?? '—')),
                              DataCell(
                                PopupMenuButton<String>(
                                  onSelected: (action) {
                                    if (action == 'edit') {
                                      _openSupplierForm(existing: row);
                                    } else if (action == 'deactivate') {
                                      _confirmDeactivateSupplier(row);
                                    }
                                  },
                                  itemBuilder: (_) => const [
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: Text('Editar proveedor'),
                                    ),
                                    PopupMenuItem(
                                      value: 'deactivate',
                                      child: Text('Desactivar'),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildShoppingListTab(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final listAsync = ref.watch(plannedShoppingListProvider);
    final budgetCop4 = ref.watch(shoppingBudgetCop4Provider);

    final items = listAsync.valueOrNull ?? const <ShoppingListEntry>[];
    final estimatedTotalCop4 = items.fold<int>(
      0,
      (sum, entry) => sum + entry.item.estimatedLineCostCop4,
    );
    final remainingCop4 = budgetCop4 == null
        ? null
        : (budgetCop4 - estimatedTotalCop4);
    final catalogEntries = items
        .where((e) => e.item.productId != null)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: 240,
                  child: TextField(
                    controller: _budgetCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Presupuesto disponible (COP)',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (raw) {
                      final clean = raw
                          .trim()
                          .replaceAll('.', '')
                          .replaceAll(',', '');
                      final parsed = int.tryParse(clean);
                      ref.read(shoppingBudgetCop4Provider.notifier).state =
                          (parsed == null || parsed < 0)
                          ? null
                          : Money.fromPesos(parsed).cop4;
                    },
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total estimado lista',
                      style: theme.textTheme.bodySmall,
                    ),
                    Text(
                      Money.fromCop4(estimatedTotalCop4).formatCop(),
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                if (remainingCop4 != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        remainingCop4 < 0
                            ? 'Excede el presupuesto'
                            : 'Disponible',
                        style: theme.textTheme.bodySmall,
                      ),
                      Text(
                        Money.fromCop4(remainingCop4.abs()).formatCop(),
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: remainingCop4 < 0
                              ? theme.colorScheme.error
                              : AppColors.localOnlineDot,
                        ),
                      ),
                    ],
                  ),
                FilledButton.icon(
                  onPressed: catalogEntries.isEmpty
                      ? null
                      : () {
                          final drafts = catalogEntries.map((entry) {
                            return PurchaseLineDraft(
                              productId: entry.item.productId!,
                              productName: entry.displayLabel,
                              presentationId: entry.item.presentationId,
                              presentationName: entry.presentationName,
                              presentationQtyMilli: entry.item.plannedQtyMilli,
                              unitsPerPresentationMilli:
                                  entry.unitsPerPresentationMilli ??
                                  Quantity.scale,
                              lineCostCop4: entry.item.estimatedLineCostCop4,
                            );
                          }).toList();
                          final ids = catalogEntries
                              .map((e) => e.item.id)
                              .toList();
                          _openPurchaseForm(
                            initialLines: drafts,
                            shoppingListItemIds: ids,
                          );
                        },
                  icon: const Icon(Icons.shopping_cart_checkout, size: 18),
                  label: Text(l10n.actionConvertListToPurchase),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: listAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('Error al cargar lista: $err'),
              data: (rows) {
                if (rows.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Center(
                      child: Text(
                        l10n.emptyShoppingListMessage,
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
                      isDark ? AppColors.darkCanvas : const Color(0xFFF1F5F9),
                    ),
                    columns: const [
                      DataColumn(label: Text('Artículo')),
                      DataColumn(label: Text('Presentación')),
                      DataColumn(numeric: true, label: Text('Cantidad')),
                      DataColumn(numeric: true, label: Text('Stock actual')),
                      DataColumn(numeric: true, label: Text('Costo estimado')),
                      DataColumn(label: Text('Quitar')),
                    ],
                    rows: [
                      for (final entry in rows)
                        DataRow(
                          cells: [
                            DataCell(Text(entry.displayLabel)),
                            DataCell(Text(entry.presentationName ?? 'Unidad')),
                            DataCell(Text(entry.plannedQty.format())),
                            DataCell(
                              Text(
                                entry.currentStockMilli == null
                                    ? '—'
                                    : Quantity.fromMilli(
                                        entry.currentStockMilli!,
                                      ).format(),
                              ),
                            ),
                            DataCell(Text(entry.estimatedCost.formatCop())),
                            DataCell(
                              IconButton(
                                tooltip: 'Quitar de la lista',
                                icon: const Icon(Icons.delete_outline, size: 19),
                                onPressed: () => ref
                                    .read(purchasesRepositoryProvider)
                                    .deleteShoppingListItem(entry.item.id),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  static String _paymentLabel(PurchasePaymentMethod method) {
    return switch (method) {
      PurchasePaymentMethod.cash => 'Efectivo',
      PurchasePaymentMethod.nequi => 'Nequi',
      PurchasePaymentMethod.mixed => 'Mixto',
      PurchasePaymentMethod.externalPersonal => 'Fondo externo',
    };
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedBg = isDark
        ? AppColors.darkPrimarySoft
        : AppColors.primarySoft;
    final selectedFg = isDark ? AppColors.darkPrimary : AppColors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? selectedBg : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? selectedFg : null,
          ),
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
