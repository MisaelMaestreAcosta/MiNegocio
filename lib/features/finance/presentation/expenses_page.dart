import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/finance/presentation/expense_categories_dialog.dart';
import 'package:mi_negocio/features/finance/presentation/expense_form_dialog.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Operating and shared household/store expenses screen aligned with the Figma prototype.
class ExpensesPage extends ConsumerWidget {
  const ExpensesPage({super.key});

  Future<void> _pickMonth(BuildContext context, WidgetRef ref, String current) async {
    final parts = current.split('-');
    final initial = parts.length == 2
        ? DateTime(int.parse(parts[0]), int.parse(parts[1]), 1)
        : DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      final ym =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}';
      ref.read(selectedExpenseMonthProvider.notifier).state = ym;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedMonth = ref.watch(selectedExpenseMonthProvider);
    final expensesAsync = ref.watch(expensesForSelectedMonthProvider);

    final items = expensesAsync.valueOrNull ?? const <ExpenseSummary>[];
    final totalAllocatedCop4 = items
        .where(
          (e) =>
              e.allocationStatus == ExpenseAllocationStatus.allocated &&
              e.expense.businessAmountCop4 != null,
        )
        .fold<int>(0, (sum, e) => sum + e.expense.businessAmountCop4!);
    final sharedPortionCop4 = items
        .where(
          (e) =>
              e.allocationStatus == ExpenseAllocationStatus.allocated &&
              e.expense.businessShareBps != null &&
              e.expense.businessShareBps! < 10000 &&
              e.expense.businessAmountCop4 != null,
        )
        .fold<int>(0, (sum, e) => sum + e.expense.businessAmountCop4!);
    final pendingAllocationCount = items
        .where(
          (e) =>
              e.allocationStatus == ExpenseAllocationStatus.pendingAllocation,
        )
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
                    l10n.navExpenses,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.expensesSubtitle,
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
                    onPressed: () => _pickMonth(context, ref, selectedMonth),
                    icon: const Icon(Icons.calendar_today_outlined, size: 16),
                    label: Text(selectedMonth),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      showDialog<void>(
                        context: context,
                        builder: (_) => const ExpenseCategoriesDialog(),
                      );
                    },
                    icon: const Icon(Icons.category_outlined, size: 18),
                    label: Text(l10n.actionExpenseCategories),
                  ),
                  FilledButton.icon(
                    onPressed: () {
                      showDialog<bool>(
                        context: context,
                        builder: (_) => const ExpenseFormDialog(),
                      );
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.actionRegisterExpense),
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
                _ExpenseKpiCard(
                  label: l10n.kpiMonthExpenses,
                  value: Money.fromCop4(totalAllocatedCop4).formatCop(),
                ),
                _ExpenseKpiCard(
                  label: l10n.kpiSharedExpenses,
                  value: Money.fromCop4(sharedPortionCop4).formatCop(),
                ),
                _ExpenseKpiCard(
                  label: l10n.kpiPendingAllocation,
                  value: pendingAllocationCount.toString(),
                  accentColor: pendingAllocationCount > 0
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

          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.expensesTableTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.expensesTableSubtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  expensesAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(28),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (err, _) => Text('Error al cargar gastos: $err'),
                    data: (rows) {
                      if (rows.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 28),
                          child: Center(
                            child: Text(
                              l10n.emptyExpensesMessage,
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
                          columns: const [
                            DataColumn(label: Text('Fecha')),
                            DataColumn(label: Text('Concepto')),
                            DataColumn(label: Text('Categoría')),
                            DataColumn(label: Text('Recibo / % Negocio')),
                            DataColumn(label: Text('Medio')),
                            DataColumn(numeric: true, label: Text('Valor negocio')),
                            DataColumn(label: Text('Estado')),
                            DataColumn(label: Text('Acciones')),
                          ],
                          rows: [
                            for (final item in rows)
                              DataRow(
                                cells: [
                                  DataCell(Text(item.expense.expenseDate)),
                                  DataCell(Text(item.expense.description)),
                                  DataCell(Text(item.categoryName)),
                                  DataCell(
                                    Text(
                                      item.businessSharePercent == null
                                          ? '${item.totalBill.formatCop()} (—)'
                                          : '${item.totalBill.formatCop()} · ${item.businessSharePercent!.toStringAsFixed(0)} %',
                                    ),
                                  ),
                                  DataCell(Text(_sourceLabel(item.paidFrom))),
                                  DataCell(
                                    Text(
                                      item.businessAmount?.formatCop() ??
                                          'Pendiente',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(_statusLabel(item.allocationStatus)),
                                  ),
                                  DataCell(
                                    TextButton(
                                      onPressed: () {
                                        showDialog<bool>(
                                          context: context,
                                          builder: (_) => ExpenseFormDialog(
                                            existingForAllocationEdit: item,
                                          ),
                                        );
                                      },
                                      child: const Text('Ajustar reparto'),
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
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => context.go('/profit-loss'),
              icon: const Icon(Icons.arrow_forward, size: 16),
              iconAlignment: IconAlignment.end,
              label: Text(l10n.seeProfitEffectLink),
            ),
          ),
        ],
      ),
    );
  }

  static String _sourceLabel(ExpensePaymentSource source) {
    return switch (source) {
      ExpensePaymentSource.cashDrawer => 'Caja',
      ExpensePaymentSource.nequiBusiness => 'Nequi',
      ExpensePaymentSource.personalHome => 'Hogar',
    };
  }

  static String _statusLabel(ExpenseAllocationStatus status) {
    return switch (status) {
      ExpenseAllocationStatus.allocated => 'Aplicado',
      ExpenseAllocationStatus.pendingAllocation => 'Pendiente reparto',
      ExpenseAllocationStatus.absorbedInProductCost => 'En costo producto',
    };
  }
}

class _ExpenseKpiCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? accentColor;

  const _ExpenseKpiCard({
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
