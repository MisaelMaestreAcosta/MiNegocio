import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Home dashboard shell matching the minimalist Figma desktop layout.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
                subtitle: '0',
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
  final Widget action;

  const _HeroCard({
    required this.backgroundColor,
    this.titleColor,
    required this.title,
    required this.subtitle,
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
          Text(subtitle, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 18),
          action,
        ],
      ),
    );
  }
}
