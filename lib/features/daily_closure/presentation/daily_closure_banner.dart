import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/daily_closure/presentation/daily_closure_dialog.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Summary card showing daily closure coverage, unitemized balance and gross profit.
class DailyClosureBanner extends StatelessWidget {
  final DailyClosureReconciliation reconciliation;

  const DailyClosureBanner({super.key, required this.reconciliation});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final statusInfo = _statusVisual(context, l10n, reconciliation.status);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.closureCardTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusInfo.bgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        statusInfo.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: statusInfo.fgColor,
                        ),
                      ),
                    ),
                  ],
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    showDialog<bool>(
                      context: context,
                      builder: (_) => DailyClosureDialog(
                        businessDate: reconciliation.businessDate,
                        initialReconciliation: reconciliation,
                      ),
                    );
                  },
                  icon: const Icon(Icons.task_alt_outlined, size: 18),
                  label: Text(
                    reconciliation.currentClosure == null
                        ? l10n.actionCloseDay
                        : l10n.actionReopenClosure,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 28,
              runSpacing: 10,
              children: [
                _MetricItem(
                  label: 'Ingreso del día',
                  value: reconciliation.status == DailyClosureStatus.noInformation
                      ? 'Sin información'
                      : reconciliation.effectiveTotalSales.formatCop(),
                  isDark: isDark,
                ),
                _MetricItem(
                  label: 'Detallado',
                  value: reconciliation.totalItemizedSales.formatCop(),
                  isDark: isDark,
                ),
                _MetricItem(
                  label: 'Pendiente de desglose',
                  value: reconciliation.unitemizedSales.formatCop(),
                  isDark: isDark,
                ),
                _MetricItem(
                  label: 'Utilidad bruta comprobable',
                  value: reconciliation.supportedGrossProfit.formatCop(),
                  isDark: isDark,
                ),
              ],
            ),
            if (reconciliation.status ==
                DailyClosureStatus.discrepancyReview) ...[
              const SizedBox(height: 10),
              Text(
                'El detalle supera el total declarado por ${reconciliation.discrepancy.formatCop()}. Corrige el cierre o revisa las ventas.',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  _StatusVisual _statusVisual(
    BuildContext context,
    AppLocalizations l10n,
    DailyClosureStatus status,
  ) {
    final theme = Theme.of(context);
    return switch (status) {
      DailyClosureStatus.noInformation => _StatusVisual(
        label: l10n.closureStatusNoInfo,
        bgColor: const Color(0xFFE2E8F0),
        fgColor: const Color(0xFF475569),
      ),
      DailyClosureStatus.open => _StatusVisual(
        label: l10n.closureStatusOpen,
        bgColor: AppColors.primarySoft,
        fgColor: AppColors.primary,
      ),
      DailyClosureStatus.partial => _StatusVisual(
        label: l10n.closureStatusPartial,
        bgColor: AppColors.warningSurface,
        fgColor: AppColors.warningText,
      ),
      DailyClosureStatus.complete => _StatusVisual(
        label: l10n.closureStatusComplete,
        bgColor: const Color(0xFFDCFCE7),
        fgColor: const Color(0xFF166534),
      ),
      DailyClosureStatus.confirmedZeroSales => _StatusVisual(
        label: l10n.closureStatusZeroConfirmed,
        bgColor: const Color(0xFFDCFCE7),
        fgColor: const Color(0xFF166534),
      ),
      DailyClosureStatus.discrepancyReview => _StatusVisual(
        label: l10n.closureStatusDiscrepancy,
        bgColor: theme.colorScheme.errorContainer,
        fgColor: theme.colorScheme.error,
      ),
    };
  }
}

class _MetricItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _MetricItem({
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _StatusVisual {
  final String label;
  final Color bgColor;
  final Color fgColor;

  const _StatusVisual({
    required this.label,
    required this.bgColor,
    required this.fgColor,
  });
}
