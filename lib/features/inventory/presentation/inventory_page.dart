import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_excel_parser.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/inventory/presentation/excel_import_dialog.dart';
import 'package:mi_negocio/features/inventory/presentation/price_simulator_dialog.dart';
import 'package:mi_negocio/features/inventory/presentation/product_form_dialog.dart';
import 'package:mi_negocio/features/inventory/presentation/stock_adjustment_dialog.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Inventory catalog, opening Excel import, adjustments and unit profitability screen.
class InventoryPage extends ConsumerStatefulWidget {
  const InventoryPage({super.key});

  @override
  ConsumerState<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends ConsumerState<InventoryPage> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _downloadTemplate() async {
    final path = await FilePicker.platform.saveFile(
      dialogTitle: 'Guardar plantilla Excel de inventario',
      fileName: 'plantilla_inventario_minegocio.xlsx',
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );
    if (path == null) return;
    await File(path).writeAsBytes(
      InventoryExcelParser.buildTemplateBytes(),
      flush: true,
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Plantilla guardada en $path')),
      );
    }
  }

  Future<void> _openImportDialog() async {
    final result = await showDialog<ExcelImportResult>(
      context: context,
      builder: (_) => const ExcelImportDialog(),
    );
    if (result != null && mounted) {
      final msg = result.wasDuplicateBatch
          ? 'El lote ya estaba importado; no se duplicaron existencias.'
          : 'Importación completada: ${result.importedCount} productos agregados.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Future<void> _openProductForm({ProductSummary? existing}) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => ProductFormDialog(existing: existing),
    );
  }

  Future<void> _openStockAdjustment(ProductSummary summary) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => StockAdjustmentDialog(summary: summary),
    );
  }

  Future<void> _openPresentations(ProductSummary summary) async {
    await showDialog<void>(
      context: context,
      builder: (_) => PresentationsDialog(summary: summary),
    );
  }

  Future<void> _confirmDeactivate(ProductSummary summary) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Desactivar producto'),
        content: Text(
          '¿Deseas desactivar "${summary.displayName}" del catálogo activo? Sus registros históricos se conservarán.',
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
          .read(inventoryRepositoryProvider)
          .deactivateProduct(summary.product.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final productsAsync = ref.watch(productSummariesProvider);
    final activeFilter = ref.watch(inventoryFilterProvider);

    final items = productsAsync.valueOrNull ?? const <ProductSummary>[];
    final totalProducts = items.length;
    final totalMilli = items.fold<int>(
      0,
      (sum, item) => sum + item.product.currentStockMilli,
    );
    final belowMinimumCount = items.where((item) => item.isBelowMinimum).length;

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
                    l10n.navInventory,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.inventorySubtitle,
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
                    onPressed: _downloadTemplate,
                    icon: const Icon(Icons.table_chart_outlined, size: 18),
                    label: Text(l10n.actionExcelTemplate),
                  ),
                  OutlinedButton.icon(
                    onPressed: _openImportDialog,
                    icon: const Icon(Icons.upload_file_outlined, size: 18),
                    label: Text(l10n.actionImportExcel),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog<void>(
                        context: context,
                        builder: (_) => const PriceSimulatorDialog(),
                      );
                    },
                    icon: const Icon(Icons.calculate_outlined, size: 18),
                    label: Text(l10n.actionPriceSimulator),
                  ),
                  FilledButton.icon(
                    onPressed: () => _openProductForm(),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.actionNewProduct),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),

          // 3 KPI summary cards matching Figma
          LayoutBuilder(
            builder: (context, constraints) {
              final cards = [
                _KpiCard(
                  label: l10n.kpiRegisteredProducts,
                  value: totalProducts.toString(),
                ),
                _KpiCard(
                  label: l10n.kpiAvailableUnits,
                  value: Quantity.fromMilli(totalMilli).format(),
                ),
                _KpiCard(
                  label: l10n.kpiBelowMinimum,
                  value: belowMinimumCount.toString(),
                  accentColor: belowMinimumCount > 0
                      ? AppColors.practiceDot
                      : null,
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
          const SizedBox(height: 22),

          // Main catalog card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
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
                            l10n.catalogTitle,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.catalogSubtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 300,
                        child: TextField(
                          controller: _searchCtrl,
                          decoration: InputDecoration(
                            isDense: true,
                            prefixIcon: const Icon(Icons.search, size: 19),
                            hintText: l10n.searchProductsHint,
                            border: const OutlineInputBorder(),
                            suffixIcon: _searchCtrl.text.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.clear, size: 18),
                                    onPressed: () {
                                      _searchCtrl.clear();
                                      ref
                                          .read(
                                            inventorySearchQueryProvider
                                                .notifier,
                                          )
                                          .state = '';
                                      setState(() {});
                                    },
                                  ),
                          ),
                          onChanged: (value) {
                            ref
                                    .read(inventorySearchQueryProvider.notifier)
                                    .state =
                                value;
                            setState(() {});
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _FilterChipButton(
                        label: l10n.filterAll,
                        selected: activeFilter == InventoryFilter.all,
                        onSelected: () =>
                            ref.read(inventoryFilterProvider.notifier).state =
                                InventoryFilter.all,
                      ),
                      _FilterChipButton(
                        label: l10n.filterLowStock,
                        selected: activeFilter == InventoryFilter.lowStock,
                        onSelected: () =>
                            ref.read(inventoryFilterProvider.notifier).state =
                                InventoryFilter.lowStock,
                      ),
                      _FilterChipButton(
                        label: l10n.filterPendingCost,
                        selected: activeFilter == InventoryFilter.pendingCost,
                        onSelected: () =>
                            ref.read(inventoryFilterProvider.notifier).state =
                                InventoryFilter.pendingCost,
                      ),
                      _FilterChipButton(
                        label: l10n.filterLossMargin,
                        selected: activeFilter == InventoryFilter.lossMargin,
                        onSelected: () =>
                            ref.read(inventoryFilterProvider.notifier).state =
                                InventoryFilter.lossMargin,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  productsAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (err, _) => Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text('Error al cargar productos: $err'),
                    ),
                    data: (rows) {
                      if (rows.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 36),
                          child: Center(
                            child: Text(
                              l10n.emptyCatalogMessage,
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
                            DataColumn(label: Text(l10n.colProduct)),
                            DataColumn(label: Text(l10n.colCategory)),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colStock),
                            ),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colMinStock),
                            ),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colCost),
                            ),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colSalePrice),
                            ),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colUnitProfit),
                            ),
                            DataColumn(
                              numeric: true,
                              label: Text(l10n.colMargin),
                            ),
                            DataColumn(label: Text(l10n.colActions)),
                          ],
                          rows: [
                            for (final item in rows)
                              _buildProductRow(context, l10n, item),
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

  DataRow _buildProductRow(
    BuildContext context,
    AppLocalizations l10n,
    ProductSummary item,
  ) {
    final theme = Theme.of(context);
    final prof = item.profitability;

    final profitText = prof.isCostPending
        ? l10n.pendingCostLabel
        : prof.unitProfit!.formatCop();
    final marginText = prof.grossMarginPercent == null
        ? '-'
        : '${prof.grossMarginPercent!.toStringAsFixed(1)} %';

    return DataRow(
      cells: [
        DataCell(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.displayName,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              if (item.presentations.isNotEmpty)
                Text(
                  item.presentations
                      .map(
                        (p) =>
                            '${p.presentationName} (${Quantity.fromMilli(p.unitsPerPresentationMilli).format()})',
                      )
                      .join(' · '),
                  style: theme.textTheme.bodySmall,
                ),
            ],
          ),
        ),
        DataCell(Text(item.categoryName ?? '—')),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.currentStock.format(),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: item.isBelowMinimum ? AppColors.practiceDot : null,
                ),
              ),
              if (item.isBelowMinimum) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warningSurface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    l10n.restockBadgeLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.warningText,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        DataCell(Text(item.minStock.format())),
        DataCell(
          Text(
            item.unitCost?.formatCop() ?? l10n.pendingCostLabel,
            style: TextStyle(
              color: item.unitCost == null ? AppColors.practiceDot : null,
              fontStyle: item.unitCost == null
                  ? FontStyle.italic
                  : FontStyle.normal,
            ),
          ),
        ),
        DataCell(Text(item.salePrice.formatCop())),
        DataCell(
          Text(
            profitText,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: prof.isLoss
                  ? theme.colorScheme.error
                  : (prof.isCostPending ? AppColors.practiceDot : null),
            ),
          ),
        ),
        DataCell(
          Text(
            marginText,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: prof.isLoss ? theme.colorScheme.error : null,
            ),
          ),
        ),
        DataCell(
          PopupMenuButton<String>(
            tooltip: l10n.colActions,
            onSelected: (action) {
              switch (action) {
                case 'edit':
                  _openProductForm(existing: item);
                case 'presentations':
                  _openPresentations(item);
                case 'adjust':
                  _openStockAdjustment(item);
                case 'simulate':
                  showDialog<void>(
                    context: context,
                    builder: (_) => PriceSimulatorDialog(
                      initialCost: item.unitCost,
                      initialPrice: item.salePrice,
                    ),
                  );
                case 'deactivate':
                  _confirmDeactivate(item);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'edit', child: Text(l10n.actionEdit)),
              PopupMenuItem(
                value: 'presentations',
                child: Text(l10n.actionManagePresentations),
              ),
              PopupMenuItem(
                value: 'adjust',
                child: Text(l10n.actionAdjustStock),
              ),
              PopupMenuItem(
                value: 'simulate',
                child: Text(l10n.actionPriceSimulator),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'deactivate',
                child: Text(l10n.actionDeactivate),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? accentColor;

  const _KpiCard({
    required this.label,
    required this.value,
    this.accentColor,
  });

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
                color: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }
}
