import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mi_negocio/app/app_shell.dart';
import 'package:mi_negocio/core/widgets/module_placeholder_page.dart';
import 'package:mi_negocio/features/home/presentation/home_page.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Declarative desktop router for all MiNegocio modules.
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(currentPath: state.uri.path, child: child);
        },
        routes: [
          GoRoute(path: '/', builder: (context, state) => const HomePage()),
          GoRoute(
            path: '/inventory',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navInventory,
              icon: Icons.inventory_2_outlined,
            ),
          ),
          GoRoute(
            path: '/sales',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navSales,
              icon: Icons.receipt_long_outlined,
            ),
          ),
          GoRoute(
            path: '/purchases',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navPurchases,
              icon: Icons.local_shipping_outlined,
            ),
          ),
          GoRoute(
            path: '/expenses',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navExpenses,
              icon: Icons.credit_card_outlined,
            ),
          ),
          GoRoute(
            path: '/profit-loss',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navProfitAndLoss,
              icon: Icons.show_chart,
            ),
          ),
          GoRoute(
            path: '/cash',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navCash,
              icon: Icons.point_of_sale_outlined,
            ),
          ),
          GoRoute(
            path: '/orders',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navOrders,
              icon: Icons.assignment_outlined,
            ),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => ModulePlaceholderPage(
              title: AppLocalizations.of(context)!.navSettings,
              icon: Icons.settings_outlined,
            ),
          ),
        ],
      ),
    ],
  );
}
