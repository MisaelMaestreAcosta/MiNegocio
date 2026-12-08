import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/finance/presentation/cash_movement_dialogs.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Cash drawer and personal/business Nequi reconciliation screen aligned with Figma.
class CashPage extends ConsumerWidget {
  const CashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedDate = ref.watch(selectedCashDateProvider);
    final activeTab = ref.watch(cashTabProvider);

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
                    l10n.navCash,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.cashSubtitle,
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
                        ref.read(selectedCashDateProvider.notifier).state =
                            formatIsoDate(picked);
                      }
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 16),
                    label: Text(selectedDate),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog<bool>(
                        context: context,
                        builder: (_) => ManualMoneyMovementDialog(
                          movementDate: selectedDate,
                          initialAccount: activeTab == 0
                              ? MoneyAccount.cashDrawer
                              : MoneyAccount.nequiPersonal,
                          initialDirection: MoneyDirection.inflow,
                          initialCategory: activeTab == 0
                              ? MoneyMovementCategory.openingFloat
                              : MoneyMovementCategory.ownerContribution,
                          title: l10n.actionCashFloatOrContribution,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: Text(l10n.actionCashFloatOrContribution),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog<bool>(
                        context: context,
                        builder: (_) => ManualMoneyMovementDialog(
                          movementDate: selectedDate,
                          initialAccount: activeTab == 0
                              ? MoneyAccount.cashDrawer
                              : MoneyAccount.nequiPersonal,
                          initialDirection: MoneyDirection.outflow,
                          initialCategory:
                              MoneyMovementCategory.ownerWithdrawal,
                          title: 'Registrar retiro personal',
                        ),
                      );
                    },
                    icon: const Icon(Icons.remove_circle_outline, size: 18),
                    label: Text(l10n.actionOwnerWithdrawal),
                  ),
                  FilledButton.icon(
                    onPressed: () {
                      showDialog<bool>(
                        context: context,
                        builder: (_) => AccountTransferDialog(
                          movementDate: selectedDate,
                        ),
                      );
                    },
                    icon: const Icon(Icons.swap_horiz, size: 18),
                    label: Text(l10n.actionTransferBetweenAccounts),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Pill switcher matching Purchases screen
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
                  _CashTabPill(
                    label: l10n.cashTabDrawer,
                    selected: activeTab == 0,
                    onTap: () => ref.read(cashTabProvider.notifier).state = 0,
                  ),
                  _CashTabPill(
                    label: l10n.cashTabNequi,
                    selected: activeTab == 1,
                    onTap: () => ref.read(cashTabProvider.notifier).state = 1,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          if (activeTab == 0)
            _buildCashDrawerTab(context, ref, l10n)
          else
            _buildNequiTab(context, ref, l10n, selectedDate),

          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => context.go('/sales'),
              icon: const Icon(Icons.arrow_forward, size: 16),
              iconAlignment: IconAlignment.end,
              label: Text(l10n.seeCounterSalesLink),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCashDrawerTab(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final drawerAsync = ref.watch(cashDrawerSummaryProvider);

    return drawerAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Text('Error al cargar caja: $err'),
      data: (summary) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ThreeKpiRow(
              cards: [
                _CashKpiCard(
                  label: l10n.kpiExpectedCash,
                  value: summary.expectedCash.formatCop(),
                ),
                _CashKpiCard(
                  label: l10n.kpiCashIn,
                  value: summary.totalCashIn.formatCop(),
                ),
                _CashKpiCard(
                  label: l10n.kpiCashOut,
                  value: summary.cashOut.formatCop(),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.cashMovementsTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Base inicial del día: ${summary.openingFloat.formatCop()}. Las ventas por Nequi se consultan en la pestaña Nequi.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (summary.movements.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: Text(
                            'No hay movimientos de efectivo registrados en esta fecha.',
                          ),
                        ),
                      )
                    else
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowColor: WidgetStatePropertyAll(
                            isDark
                                ? AppColors.darkCanvas
                                : const Color(0xFFF1F5F9),
                          ),
                          columns: const [
                            DataColumn(label: Text('Hora')),
                            DataColumn(label: Text('Movimiento')),
                            DataColumn(label: Text('Tipo')),
                            DataColumn(numeric: true, label: Text('Importe')),
                          ],
                          rows: [
                            for (final mov in summary.movements)
                              DataRow(
                                cells: [
                                  DataCell(
                                    Text(_formatTime(mov.movementTimestamp)),
                                  ),
                                  DataCell(
                                    Text(
                                      mov.notes ??
                                          _categoryLabel(
                                            MoneyMovementCategory.fromDb(
                                              mov.category,
                                            ),
                                          ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      _categoryLabel(
                                        MoneyMovementCategory.fromDb(
                                          mov.category,
                                        ),
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      '${mov.direction == 'IN' ? '+' : '-'} ${Money.fromCop4(mov.amountCop4).formatCop()}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: mov.direction == 'IN'
                                            ? AppColors.localOnlineDot
                                            : theme.colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNequiTab(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String selectedDate,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final nequiAsync = ref.watch(nequiLedgerSummaryProvider);

    return nequiAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Text('Error al cargar Nequi: $err'),
      data: (summary) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ThreeKpiRow(
              cards: [
                _CashKpiCard(
                  label: l10n.kpiNequiCommercialSales,
                  value: summary.businessSalesIn.formatCop(),
                ),
                _CashKpiCard(
                  label: l10n.kpiNequiBusinessOutflows,
                  value: summary.businessOutflows.formatCop(),
                ),
                _CashKpiCard(
                  label: l10n.kpiNequiPendingReview,
                  value: summary.pendingClassificationCount.toString(),
                  accentColor: summary.pendingClassificationCount > 0
                      ? AppColors.practiceDot
                      : null,
                ),
              ],
            ),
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
                              'Movimientos de Nequi',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Los movimientos personales o pendientes no suman a ventas ni utilidad del negocio.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                          ],
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            showDialog<bool>(
                              context: context,
                              builder: (_) => ManualMoneyMovementDialog(
                                movementDate: selectedDate,
                                initialAccount: MoneyAccount.nequiPersonal,
                                initialDirection: MoneyDirection.inflow,
                                initialCategory:
                                    MoneyMovementCategory.pendingClassification,
                                title: l10n.actionRecordNequiMovement,
                              ),
                            );
                          },
                          icon: const Icon(Icons.add, size: 18),
                          label: Text(l10n.actionRecordNequiMovement),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (summary.movements.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: Text(
                            'No hay movimientos en Nequi registrados en esta fecha.',
                          ),
                        ),
                      )
                    else
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowColor: WidgetStatePropertyAll(
                            isDark
                                ? AppColors.darkCanvas
                                : const Color(0xFFF1F5F9),
                          ),
                          columns: const [
                            DataColumn(label: Text('Hora')),
                            DataColumn(label: Text('Movimiento')),
                            DataColumn(label: Text('Clasificación')),
                            DataColumn(numeric: true, label: Text('Importe')),
                            DataColumn(label: Text('Conciliación / Acción')),
                          ],
                          rows: [
                            for (final mov in summary.movements)
                              _buildNequiRow(context, ref, mov),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  DataRow _buildNequiRow(
    BuildContext context,
    WidgetRef ref,
    MoneyMovement mov,
  ) {
    final theme = Theme.of(context);
    final category = MoneyMovementCategory.fromDb(mov.category);
    final isPending = category == MoneyMovementCategory.pendingClassification;

    return DataRow(
      cells: [
        DataCell(Text(_formatTime(mov.movementTimestamp))),
        DataCell(Text(mov.notes ?? _categoryLabel(category))),
        DataCell(Text(_categoryLabel(category))),
        DataCell(
          Text(
            '${mov.direction == 'IN' ? '+' : '-'} ${Money.fromCop4(mov.amountCop4).formatCop()}',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: mov.direction == 'IN'
                  ? AppColors.localOnlineDot
                  : theme.colorScheme.error,
            ),
          ),
        ),
        DataCell(
          isPending
              ? PopupMenuButton<MoneyMovementCategory>(
                  tooltip: 'Clasificar movimiento',
                  onSelected: (newCat) {
                    ref
                        .read(cashRepositoryProvider)
                        .reclassifyPendingMovement(
                          movementId: mov.id,
                          newCategory: newCat,
                        );
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: MoneyMovementCategory.personalNonBusiness,
                      child: Text('Marcar como personal (no negocio)'),
                    ),
                    PopupMenuItem(
                      value: MoneyMovementCategory.ownerContribution,
                      child: Text('Marcar como aporte al negocio'),
                    ),
                    PopupMenuItem(
                      value: MoneyMovementCategory.ownerWithdrawal,
                      child: Text('Marcar como retiro personal'),
                    ),
                  ],
                  child: const Chip(
                    label: Text('Clasificar ▾'),
                    backgroundColor: AppColors.warningSurface,
                  ),
                )
              : TextButton(
                  onPressed: () {
                    ref
                        .read(cashRepositoryProvider)
                        .reconcileMovement(
                          movementId: mov.id,
                          isReconciled: !mov.isReconciled,
                        );
                  },
                  child: Text(mov.isReconciled ? 'Conciliado ✓' : 'Conciliar'),
                ),
        ),
      ],
    );
  }

  static String _formatTime(String isoTimestamp) {
    final dt = DateTime.tryParse(isoTimestamp);
    if (dt == null) return '—';
    return DateFormat('HH:mm').format(dt.toLocal());
  }

  static String _categoryLabel(MoneyMovementCategory category) {
    return switch (category) {
      MoneyMovementCategory.salePayment => 'Cobro de venta',
      MoneyMovementCategory.saleRefund => 'Devolución',
      MoneyMovementCategory.purchasePayment => 'Pago de compra',
      MoneyMovementCategory.businessExpense => 'Gasto del negocio',
      MoneyMovementCategory.openingFloat => 'Base de caja',
      MoneyMovementCategory.ownerContribution => 'Aporte personal',
      MoneyMovementCategory.ownerWithdrawal => 'Retiro personal',
      MoneyMovementCategory.transferIn => 'Traslado recibido',
      MoneyMovementCategory.transferOut => 'Traslado enviado',
      MoneyMovementCategory.personalNonBusiness => 'Personal (excluido)',
      MoneyMovementCategory.pendingClassification => 'Pendiente de revisar',
    };
  }
}

class _ThreeKpiRow extends StatelessWidget {
  final List<Widget> cards;

  const _ThreeKpiRow({required this.cards});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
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
    );
  }
}

class _CashKpiCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? accentColor;

  const _CashKpiCard({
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

class _CashTabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CashTabPill({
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
