import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/application/daily_closure_providers.dart';
import 'package:mi_negocio/features/daily_closure/presentation/daily_closure_banner.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/presentation/price_simulator_dialog.dart';
import 'package:mi_negocio/features/orders/application/orders_providers.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Home dashboard aligned with the Figma desktop layout and instant margin lookup (CA01).
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _quickSearchCtrl = TextEditingController();

  @override
  void dispose() {
    _quickSearchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lowStockCount = ref.watch(lowStockCountProvider).valueOrNull ?? 0;
    final pendingOrdersCount =
        ref.watch(pendingOrdersCountProvider).valueOrNull ?? 0;
    final quickProductsAsync = ref.watch(homeQuickLookupProductsProvider);
    final todayClosure = ref.watch(todayReconciliationProvider).valueOrNull;

    final lowStockLabel = lowStockCount == 1
        ? '1 producto'
        : '$lowStockCount productos';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.navHome,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.homeGreeting,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;
              final posCard = _HeroCard(
                backgroundColor: isDark
                    ? AppColors.darkPrimarySoft
                    : AppColors.primarySoft,
                title: l10n.posCardTitle,
                subtitle: l10n.posCardSubtitle,
                action: FilledButton.icon(
                  onPressed: () => context.go('/sales'),
                  icon: const Icon(Icons.arrow_forward, size: 18),
                  iconAlignment: IconAlignment.end,
                  label: Text(l10n.newSaleAction),
                ),
              );

              final restockCard = _HeroCard(
                backgroundColor: isDark
                    ? const Color(0xFF3A2E14)
                    : AppColors.warningSurface,
                titleColor: isDark
                    ? const Color(0xFFFDE68A)
                    : AppColors.warningText,
                title: l10n.restockCardTitle,
                subtitle: lowStockLabel,
                subtitleLarge: true,
                action: TextButton.icon(
                  onPressed: () => context.go('/inventory'),
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  iconAlignment: IconAlignment.end,
                  label: Text(l10n.reviewInventoryAction),
                ),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: posCard),
                    const SizedBox(width: 16),
                    Expanded(flex: 4, child: restockCard),
                  ],
                );
              }
              return Column(
                children: [posCard, const SizedBox(height: 16), restockCard],
              );
            },
          ),
          const SizedBox(height: 22),
          if (todayClosure != null) ...[
            DailyClosureBanner(reconciliation: todayClosure),
            const SizedBox(height: 16),
          ],
          if (pendingOrdersCount > 0) ...[
            Card(
              child: ListTile(
                leading: const Icon(Icons.assignment_outlined),
                title: Text(l10n.homePendingOrdersTitle),
                subtitle: Text(
                  pendingOrdersCount == 1
                      ? '1 encargo de WhatsApp por preparar o entregar'
                      : '$pendingOrdersCount encargos de WhatsApp por preparar o entregar',
                ),
                trailing: TextButton.icon(
                  onPressed: () => context.go('/orders'),
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  iconAlignment: IconAlignment.end,
                  label: Text(l10n.homeReviewOrdersAction),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Instant counter profitability lookup card (prioridad #1 P136 / CA01)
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
                    runSpacing: 12,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.quickLookupTitle,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.quickLookupSubtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 280,
                            child: TextField(
                              controller: _quickSearchCtrl,
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: const Icon(Icons.search, size: 19),
                                hintText: l10n.quickLookupHint,
                                border: const OutlineInputBorder(),
                                suffixIcon: _quickSearchCtrl.text.isEmpty
                                    ? null
                                    : IconButton(
                                        icon: const Icon(Icons.clear, size: 18),
                                        onPressed: () {
                                          _quickSearchCtrl.clear();
                                          ref
                                                  .read(
                                                    homeQuickSearchQueryProvider
                                                        .notifier,
                                                  )
                                                  .state =
                                              '';
                                          setState(() {});
                                        },
                                      ),
                              ),
                              onChanged: (value) {
                                ref
                                        .read(
                                          homeQuickSearchQueryProvider.notifier,
                                        )
                                        .state =
                                    value;
                                setState(() {});
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton.icon(
                            onPressed: () {
                              showDialog<void>(
                                context: context,
                                builder: (_) => const PriceSimulatorDialog(),
                              );
                            },
                            icon: const Icon(
                              Icons.calculate_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.actionPriceSimulator),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  quickProductsAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (err, _) => Text('Error al consultar productos: $err'),
                    data: (items) {
                      if (items.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.quickLookupEmpty,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              TextButton.icon(
                                onPressed: () => context.go('/inventory'),
                                icon: const Icon(Icons.arrow_forward, size: 16),
                                iconAlignment: IconAlignment.end,
                                label: Text(l10n.navInventory),
                              ),
                            ],
                          ),
                        );
                      }

                      return Column(
                        children: [
                          for (var i = 0; i < items.length; i++) ...[
                            if (i > 0) const Divider(height: 1),
                            ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 4,
                              ),
                              title: Text(
                                items[i].displayName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                'Existencias: ${items[i].currentStock.format()} ${items[i].product.baseUnit} · Costo: ${items[i].unitCost?.formatCop() ?? l10n.pendingCostLabel}',
                              ),
                              trailing: Wrap(
                                spacing: 16,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        items[i].salePrice.formatCop(),
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      Text(
                                        items[i].profitability.isCostPending
                                            ? l10n.pendingCostLabel
                                            : '${items[i].profitability.unitProfit!.formatCop()} (${items[i].profitability.grossMarginPercent?.toStringAsFixed(1) ?? '-'} %)',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  items[i].profitability.isLoss
                                                  ? theme.colorScheme.error
                                                  : (items[i]
                                                            .profitability
                                                            .isCostPending
                                                        ? AppColors.practiceDot
                                                        : AppColors
                                                              .localOnlineDot),
                                            ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    tooltip: l10n.actionPriceSimulator,
                                    onPressed: () {
                                      showDialog<void>(
                                        context: context,
                                        builder: (_) => PriceSimulatorDialog(
                                          initialCost: items[i].unitCost,
                                          initialPrice: items[i].salePrice,
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.calculate_outlined,
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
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

class _HeroCard extends StatelessWidget {
  final Color backgroundColor;
  final Color? titleColor;
  final String title;
  final String subtitle;
  final bool subtitleLarge;
  final Widget action;

  const _HeroCard({
    required this.backgroundColor,
    this.titleColor,
    required this.title,
    required this.subtitle,
    this.subtitleLarge = false,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: subtitleLarge
                ? theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  )
                : theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          action,
        ],
      ),
    );
  }
}
