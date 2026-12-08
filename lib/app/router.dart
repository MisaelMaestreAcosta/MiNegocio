import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mi_negocio/app/app_shell.dart';
import 'package:mi_negocio/core/widgets/module_placeholder_page.dart';
import 'package:mi_negocio/features/finance/presentation/cash_page.dart';
import 'package:mi_negocio/features/finance/presentation/expenses_page.dart';
import 'package:mi_negocio/features/home/presentation/home_page.dart';
import 'package:mi_negocio/features/inventory/presentation/inventory_page.dart';
import 'package:mi_negocio/features/purchases/presentation/purchases_page.dart';
import 'package:mi_negocio/features/sales/presentation/sales_page.dart';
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
            builder: (context, state) => const InventoryPage(),
          ),
          GoRoute(
            path: '/sales',
            builder: (context, state) => const SalesPage(),
          ),
          GoRoute(
            path: '/purchases',
            builder: (context, state) => const PurchasesPage(),
          ),
          GoRoute(
            path: '/expenses',
            builder: (context, state) => const ExpensesPage(),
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
            builder: (context, state) => const CashPage(),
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
