import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/reports/application/reports_providers.dart';
import 'package:mi_negocio/features/reports/data/report_exporter.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Profit & Loss, cash separation, commercial rankings and CSV/PDF export workspace (RN02 / RN05 / CA02 / CA03 / CA07).
class ProfitLossPage extends ConsumerStatefulWidget {
  const ProfitLossPage({super.key});

  @override
  ConsumerState<ProfitLossPage> createState() => _ProfitLossPageState();
}

class _ProfitLossPageState extends ConsumerState<ProfitLossPage> {
  int _selectedRankingTab = 0;
  bool _exporting = false;

  Future<void> _pickCustomRange(ReportDateRange current) async {
    final start = DateTime.tryParse(current.startDate) ?? DateTime.now();
    final end = DateTime.tryParse(current.endDate) ?? start;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
      initialDateRange: DateTimeRange(start: start, end: end),
    );
    if (picked != null && mounted) {
      ref.read(selectedReportRangeProvider.notifier).state = ReportDateRange(
        startDate: formatIsoDate(picked.start),
        endDate: formatIsoDate(picked.end),
        preset: ProfitLossPeriodPreset.custom,
      );
    }
  }

  Future<void> _exportCsv(ProfitLossReport report) async {
    setState(() => _exporting = true);
    try {
      final path = await FilePicker.platform.saveFile(
        dialogTitle: 'Exportar Ganancias y Pérdidas (CSV)',
        fileName:
            'minegocio_pyg_${report.range.startDate}_${report.range.endDate}.csv',
        type: FileType.custom,
        allowedExtensions: const ['csv'],
      );
      if (path == null) return;
      final csv = ReportExporter.buildProfitLossCsv(report);
      await File(path).writeAsString(csv, flush: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Reporte CSV guardado en $path')),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _exportPdf(ProfitLossReport report) async {
    setState(() => _exporting = true);
    try {
      final path = await FilePicker.platform.saveFile(
        dialogTitle: 'Exportar Ganancias y Pérdidas (PDF)',
        fileName:
            'minegocio_pyg_${report.range.startDate}_${report.range.endDate}.pdf',
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );
      if (path == null) return;
      final pdfBytes = await ReportExporter.buildProfitLossPdf(report);
      await File(path).writeAsBytes(pdfBytes, flush: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Reporte PDF guardado en $path')),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final selectedRange = ref.watch(selectedReportRangeProvider);
    final reportAsync = ref.watch(profitLossReportProvider);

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
                    l10n.navProfitAndLoss,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.reportsSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: secondaryColor,
                    ),
                  ),
                ],
              ),
              if (reportAsync.valueOrNull != null)
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _exporting
                          ? null
                          : () => _exportCsv(reportAsync.valueOrNull!),
                      icon: const Icon(Icons.table_chart_outlined, size: 18),
                      label: Text(l10n.actionExportCsv),
                    ),
                    FilledButton.icon(
                      onPressed: _exporting
                          ? null
                          : () => _exportPdf(reportAsync.valueOrNull!),
                      icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                      label: Text(l10n.actionExportPdf),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final preset in const [
                ProfitLossPeriodPreset.today,
                ProfitLossPeriodPreset.last7Days,
                ProfitLossPeriodPreset.currentMonth,
                ProfitLossPeriodPreset.previousMonth,
              ])
                ChoiceChip(
                  label: Text(preset.labelEs),
                  selected: selectedRange.preset == preset,
                  onSelected: (_) {
                    ref.read(selectedReportRangeProvider.notifier).state =
                        ReportDateRange.forPreset(preset);
                  },
                ),
              OutlinedButton.icon(
                onPressed: () => _pickCustomRange(selectedRange),
                icon: const Icon(Icons.date_range_outlined, size: 17),
                label: Text(
                  selectedRange.preset == ProfitLossPeriodPreset.custom
                      ? '${selectedRange.startDate} → ${selectedRange.endDate}'
                      : '${selectedRange.startDate} · ${selectedRange.endDate}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          reportAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, _) => Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text('Error al calcular el reporte: $error'),
              ),
            ),
            data: (report) => _ReportContent(
              report: report,
              selectedRankingTab: _selectedRankingTab,
              onSelectRankingTab: (tab) =>
                  setState(() => _selectedRankingTab = tab),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportContent extends StatelessWidget {
  const _ReportContent({
    required this.report,
    required this.selectedRankingTab,
    required this.onSelectRankingTab,
  });

  final ProfitLossReport report;
  final int selectedRankingTab;
  final ValueChanged<int> onSelectRankingTab;

  String _formatMargin(double? percent) {
    if (percent == null) return 'Sin base';
    return '${percent.toStringAsFixed(1)} %';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final netProfitColor = report.estimatedNetProfitCop4 < 0
        ? theme.colorScheme.error
        : AppColors.localOnlineDot;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ReliabilityBanner(report: report),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final cards = [
              _ReportKpiCard(
                title: l10n.kpiEffectiveSales,
                value: Money.fromCop4(report.totalEffectiveSalesCop4).formatCop(),
                subtitle: report.unitemizedSalesCop4 > 0
                    ? 'Incluye ${Money.fromCop4(report.unitemizedSalesCop4).formatCop()} sin desglose'
                    : '100% respaldadas por cierre o ítems',
              ),
              _ReportKpiCard(
                title: l10n.kpiSupportedGrossProfit,
                value: Money.fromCop4(report.supportedGrossProfitCop4).formatCop(),
                subtitle:
                    'Margen bruto: ${_formatMargin(report.supportedGrossMarginPercent)}',
              ),
              _ReportKpiCard(
                title: l10n.kpiBusinessExpenses,
                value: Money.fromCop4(
                  report.allocatedBusinessExpensesCop4 +
                      report.inventoryLossesCop4,
                ).formatCop(),
                subtitle:
                    'Operativos + ${Money.fromCop4(report.inventoryLossesCop4).formatCop()} pérdidas',
              ),
              _ReportKpiCard(
                title: l10n.kpiEstimatedNetProfit,
                value: Money.fromCop4(report.estimatedNetProfitCop4).formatCop(),
                subtitle:
                    'Margen neto: ${_formatMargin(report.estimatedNetMarginPercent)}',
                accentColor: netProfitColor,
              ),
            ];

            if (constraints.maxWidth >= 880) {
              return Row(
                children: [
                  for (var i = 0; i < cards.length; i++) ...[
                    Expanded(child: cards[i]),
                    if (i < cards.length - 1) const SizedBox(width: 14),
                  ],
                ],
              );
            }
            if (constraints.maxWidth >= 520) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: cards[0]),
                      const SizedBox(width: 12),
                      Expanded(child: cards[1]),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: cards[2]),
                      const SizedBox(width: 12),
                      Expanded(child: cards[3]),
                    ],
                  ),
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
        LayoutBuilder(
          builder: (context, constraints) {
            final statementCard = _IncomeStatementCard(report: report);
            final cashCard = _CashAndAssetsCard(report: report);
            if (constraints.maxWidth >= 860) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: statementCard),
                  const SizedBox(width: 16),
                  Expanded(flex: 5, child: cashCard),
                ],
              );
            }
            return Column(
              children: [statementCard, const SizedBox(height: 16), cashCard],
            );
          },
        ),
        const SizedBox(height: 20),
        _DailyTrendChartCard(dailyBreakdown: report.dailyBreakdown),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final expensesCard = _ExpensesByCategoryCard(
              categories: report.expensesByCategory,
              pendingCount: report.pendingAllocationExpensesCount,
              pendingTotalCop4: report.pendingAllocationTotalBillCop4,
            );
            final servicesCard = _ServicesPerformanceCard(
              summary: report.servicesPerformance,
            );
            if (constraints.maxWidth >= 780) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: expensesCard),
                  const SizedBox(width: 16),
                  Expanded(child: servicesCard),
                ],
              );
            }
            return Column(
              children: [
                expensesCard,
                const SizedBox(height: 16),
                servicesCard,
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
                    Text(
                      'Desempeño comercial y detalle',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SegmentedButton<int>(
                      segments: [
                        ButtonSegment<int>(
                          value: 0,
                          label: Text(l10n.reportsTopItemsTitle),
                        ),
                        ButtonSegment<int>(
                          value: 1,
                          label: Text(l10n.reportsMostProfitableTitle),
                        ),
                        ButtonSegment<int>(
                          value: 2,
                          label: Text(l10n.reportsDailyBreakdownTitle),
                        ),
                      ],
                      selected: {selectedRankingTab},
                      onSelectionChanged: (s) => onSelectRankingTab(s.first),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                if (selectedRankingTab == 0)
                  _ItemRankingsList(
                    items: report.topSellingItems,
                    emptyText: l10n.reportsNoDataMessage,
                    secondaryColor: secondaryColor,
                  )
                else if (selectedRankingTab == 1)
                  _ItemRankingsList(
                    items: report.mostProfitableItems,
                    emptyText:
                        'Aún no hay ítems con costo unitario confirmado para calcular ranking de rentabilidad.',
                    secondaryColor: secondaryColor,
                  )
                else
                  _DailyBreakdownList(
                    days: report.dailyBreakdown,
                    secondaryColor: secondaryColor,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReliabilityBanner extends StatelessWidget {
  const _ReliabilityBanner({required this.report});

  final ProfitLossReport report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final (bg, fg, icon) = switch (report.reliability) {
      ReportReliabilityStatus.complete => (
        isDark ? const Color(0xFF133322) : const Color(0xFFDCFCE7),
        isDark ? const Color(0xFF86EFAC) : const Color(0xFF166534),
        Icons.verified_outlined,
      ),
      ReportReliabilityStatus.partial => (
        isDark ? const Color(0xFF3A2E14) : AppColors.warningSurface,
        isDark ? const Color(0xFFFDE68A) : AppColors.warningText,
        Icons.warning_amber_rounded,
      ),
      ReportReliabilityStatus.noData => (
        theme.colorScheme.surfaceContainerHighest,
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
        Icons.info_outline,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: fg, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  report.reliability.labelEs,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (report.completenessWarnings.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final warning in report.completenessWarnings)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  '• $warning',
                  style: theme.textTheme.bodySmall?.copyWith(color: fg),
                ),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                TextButton(
                  onPressed: () => context.go('/sales'),
                  child: const Text('Revisar cierres'),
                ),
                TextButton(
                  onPressed: () => context.go('/expenses'),
                  child: const Text('Revisar gastos'),
                ),
                TextButton(
                  onPressed: () => context.go('/inventory'),
                  child: const Text('Revisar costos de inventario'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _IncomeStatementCard extends StatelessWidget {
  const _IncomeStatementCard({required this.report});

  final ProfitLossReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.reportsStatementTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Los costos de compra de mercancía solo se descuentan cuando se venden o se pierden.',
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryColor),
            ),
            const SizedBox(height: 16),
            _StatementRow(
              label: 'Ventas efectivas del período',
              value: Money.fromCop4(report.totalEffectiveSalesCop4).formatCop(),
              isBold: true,
            ),
            _StatementRow(
              label: '  · Ventas detalladas por ítem',
              value: Money.fromCop4(report.itemizedSalesCop4).formatCop(),
              mutedColor: secondaryColor,
            ),
            _StatementRow(
              label: '  · Ventas globales sin desglose',
              value: Money.fromCop4(report.unitemizedSalesCop4).formatCop(),
              mutedColor: secondaryColor,
            ),
            const Divider(height: 18),
            _StatementRow(
              label: '(-) Costo de ventas y servicios sustentado',
              value: Money.fromCop4(report.knownCostOfSalesCop4).formatCop(),
            ),
            _StatementRow(
              label: '(=) Ganancia bruta sustentada',
              value: Money.fromCop4(report.supportedGrossProfitCop4).formatCop(),
              isBold: true,
            ),
            const Divider(height: 18),
            _StatementRow(
              label: '(-) Gastos operativos asignados al negocio',
              value: Money.fromCop4(
                report.allocatedBusinessExpensesCop4,
              ).formatCop(),
            ),
            _StatementRow(
              label: '(-) Pérdidas y daños de inventario',
              value: Money.fromCop4(report.inventoryLossesCop4).formatCop(),
            ),
            const Divider(height: 20),
            _StatementRow(
              label: '(=) Ganancia neta estimada',
              value: Money.fromCop4(report.estimatedNetProfitCop4).formatCop(),
              isBold: true,
              valueColor: report.estimatedNetProfitCop4 < 0
                  ? theme.colorScheme.error
                  : AppColors.localOnlineDot,
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _MiniTag(label: 'Completos: ${report.completeDaysCount}'),
                _MiniTag(label: 'Parciales: ${report.partialDaysCount}'),
                _MiniTag(label: 'Cero conf.: ${report.confirmedZeroDaysCount}'),
                _MiniTag(label: 'Abiertos: ${report.openDaysCount}'),
                _MiniTag(label: 'Sin info: ${report.noInfoDaysCount}'),
                if (report.discrepancyDaysCount > 0)
                  _MiniTag(label: 'Discrep.: ${report.discrepancyDaysCount}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CashAndAssetsCard extends StatelessWidget {
  const _CashAndAssetsCard({required this.report});

  final ProfitLossReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.reportsCashVsProfitTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'El dinero en caja/Nequi y los aportes personales no equivalen a ganancia comercial.',
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryColor),
            ),
            const SizedBox(height: 16),
            _StatementRow(
              label: 'Entradas comerciales (ventas)',
              value: Money.fromCop4(
                report.cashFlow.commercialInflowsCop4,
              ).formatCop(),
            ),
            _StatementRow(
              label: 'Salidas comerciales (compras, gastos, devol.)',
              value: Money.fromCop4(
                report.cashFlow.commercialOutflowsCop4,
              ).formatCop(),
            ),
            _StatementRow(
              label: 'Flujo operativo neto',
              value: Money.fromCop4(
                report.cashFlow.netOperatingCashFlowCop4,
              ).formatCop(),
              isBold: true,
            ),
            const Divider(height: 18),
            _StatementRow(
              label: 'Aportes menos retiros del dueño',
              value: Money.fromCop4(
                report.cashFlow.ownerTransfersNetCop4,
              ).formatCop(),
              mutedColor: secondaryColor,
            ),
            if (report.cashFlow.pendingNequiCount > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${report.cashFlow.pendingNequiCount} movimiento(s) Nequi pendiente(s) de clasificar.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.practiceDot,
                  ),
                ),
              ),
            const Divider(height: 20),
            Text(
              l10n.reportsInventoryAssetTitle,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _StatementRow(
              label: 'Inventario activo valorado a costo',
              value: Money.fromCop4(
                report.inventoryValuation.totalAssetValueCop4,
              ).formatCop(),
              isBold: true,
            ),
            Text(
              '${report.inventoryValuation.valuedProductsCount} productos con costo · ${report.inventoryValuation.missingCostProductsCount} sin costo · ${report.inventoryValuation.lowStockProductsCount} bajos de stock',
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryColor),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => context.go('/cash'),
                  child: const Text('Ir a Caja'),
                ),
                OutlinedButton(
                  onPressed: () => context.go('/inventory'),
                  child: const Text('Ir a Inventario'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyTrendChartCard extends StatelessWidget {
  const _DailyTrendChartCard({required this.dailyBreakdown});

  final List<DailyProfitPoint> dailyBreakdown;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final maxSales = dailyBreakdown.fold<int>(
      0,
      (maxVal, day) =>
          day.effectiveSalesCop4 > maxVal ? day.effectiveSalesCop4 : maxVal,
    );
    final visibleDays = dailyBreakdown.length > 14
        ? dailyBreakdown.sublist(dailyBreakdown.length - 14)
        : dailyBreakdown;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              children: [
                Text(
                  l10n.reportsDailyBreakdownTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Últimos ${visibleDays.length} día(s) del rango',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: secondaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (visibleDays.isEmpty || maxSales == 0)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Sin ventas registradas para graficar en este período.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: secondaryColor,
                  ),
                ),
              )
            else
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final day in visibleDays) ...[
                      Expanded(
                        child: Tooltip(
                          message:
                              '${day.date}\nVentas: ${Money.fromCop4(day.effectiveSalesCop4).formatCop()}\nGastos: ${Money.fromCop4(day.allocatedExpensesCop4).formatCop()}',
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: FractionallySizedBox(
                                    heightFactor:
                                        (day.effectiveSalesCop4 / maxSales)
                                            .clamp(0.04, 1.0),
                                    widthFactor: 0.65,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            day.status ==
                                                DailyClosureStatus.complete
                                            ? AppColors.primary
                                            : AppColors.practiceDot,
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(6),
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                day.date.substring(8),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: secondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ExpensesByCategoryCard extends StatelessWidget {
  const _ExpensesByCategoryCard({
    required this.categories,
    required this.pendingCount,
    required this.pendingTotalCop4,
  });

  final List<ExpenseCategoryBreakdown> categories;
  final int pendingCount;
  final int pendingTotalCop4;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.reportsExpensesByCategoryTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            if (categories.isEmpty)
              Text(
                'No hay gastos operativos asignados en este período.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: secondaryColor,
                ),
              )
            else
              for (final cat in categories)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${cat.categoryName} (${cat.expenseCount})',
                        ),
                      ),
                      Text(
                        Money.fromCop4(cat.businessAmountCop4).formatCop(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
            if (pendingCount > 0) ...[
              const SizedBox(height: 8),
              Text(
                '$pendingCount gasto(s) pendiente(s) de reparto (${Money.fromCop4(pendingTotalCop4).formatCop()} factura total).',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.practiceDot,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ServicesPerformanceCard extends StatelessWidget {
  const _ServicesPerformanceCard({required this.summary});

  final ServicePerformanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.reportsServicesPerformanceTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            if (summary.lineCount == 0)
              Text(
                'No se registraron copias, impresiones o encargos cobrados en este período.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: secondaryColor,
                ),
              )
            else ...[
              _StatementRow(
                label: 'Líneas cobradas (${Quantity.fromMilli(summary.netQuantityMilli).format()} u.)',
                value: '${summary.lineCount}',
              ),
              _StatementRow(
                label: 'Ingresos netos por servicios',
                value: Money.fromCop4(summary.netRevenueCop4).formatCop(),
                isBold: true,
              ),
              _StatementRow(
                label: 'Costo estimado / insumo',
                value: Money.fromCop4(summary.knownCostCop4).formatCop(),
              ),
              _StatementRow(
                label: 'Margen bruto sustentado',
                value: Money.fromCop4(
                  summary.supportedGrossProfitCop4,
                ).formatCop(),
                isBold: true,
                valueColor: AppColors.localOnlineDot,
              ),
              if (summary.hasPendingCost)
                Text(
                  'Algunos servicios no tienen costo estimado registrado.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.practiceDot,
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ItemRankingsList extends StatelessWidget {
  const _ItemRankingsList({
    required this.items,
    required this.emptyText,
    required this.secondaryColor,
  });

  final List<ItemPerformanceRow> items;
  final String emptyText;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Text(
          emptyText,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: secondaryColor),
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const Divider(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${i + 1}. ${items[i].itemName}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${items[i].lineType == SaleLineType.service ? 'Servicio' : 'Producto'} · Cant. neta: ${Quantity.fromMilli(items[i].netQuantityMilli).format()}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    Money.fromCop4(items[i].netRevenueCop4).formatCop(),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    items[i].grossProfitCop4 == null
                        ? 'Costo pendiente'
                        : 'Ganancia: ${Money.fromCop4(items[i].grossProfitCop4!).formatCop()}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: items[i].isLoss
                          ? theme.colorScheme.error
                          : (items[i].grossProfitCop4 == null
                                ? AppColors.practiceDot
                                : AppColors.localOnlineDot),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _DailyBreakdownList extends StatelessWidget {
  const _DailyBreakdownList({
    required this.days,
    required this.secondaryColor,
  });

  final List<DailyProfitPoint> days;
  final Color secondaryColor;

  String _statusLabel(DailyClosureStatus status) {
    return switch (status) {
      DailyClosureStatus.complete => 'Día completo',
      DailyClosureStatus.partial => 'Cierre parcial',
      DailyClosureStatus.open => 'Jornada abierta',
      DailyClosureStatus.confirmedZeroSales => 'Cero confirmado',
      DailyClosureStatus.noInformation => 'Sin información',
      DailyClosureStatus.discrepancyReview => 'Discrepancia',
    };
  }

  @override
  Widget build(BuildContext context) {
    final ordered = days.reversed.toList();
    return Column(
      children: [
        for (var i = 0; i < ordered.length; i++) ...[
          if (i > 0) const Divider(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${ordered[i].date} · ${_statusLabel(ordered[i].status)}',
                ),
              ),
              Text(
                'Ventas: ${Money.fromCop4(ordered[i].effectiveSalesCop4).formatCop()} · Gastos: ${Money.fromCop4(ordered[i].allocatedExpensesCop4).formatCop()}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: secondaryColor),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _ReportKpiCard extends StatelessWidget {
  const _ReportKpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    this.accentColor,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatementRow extends StatelessWidget {
  const _StatementRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
    this.mutedColor,
  });

  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;
  final Color? mutedColor;

  @override
  Widget build(BuildContext context) {
    final weight = isBold ? FontWeight.w700 : FontWeight.w400;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontWeight: weight, color: mutedColor),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: valueColor ?? mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: theme.textTheme.labelSmall),
    );
  }
}
