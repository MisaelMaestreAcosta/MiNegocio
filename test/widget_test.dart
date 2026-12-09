import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/app/app.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/daily_closure/application/daily_closure_providers.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_calculator.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/orders/application/orders_providers.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/purchases/application/purchases_providers.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es_CO');
  });

  testWidgets('renders MiNegocio desktop shell and navigates Inventory & Purchases', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1248, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const sampleProduct = ProductSummary(
      product: Product(
        id: 'prod-1',
        categoryId: 'cat-1',
        name: 'Borrador escolar',
        variantLabel: 'Blanco',
        itemKind: 'PRODUCT',
        baseUnit: 'unidad',
        salePriceCop4: 10000000,
        currentUnitCostCop4: 12000000,
        costUpdatedAt: '2026-12-05',
        costSource: 'MANUAL_ESTIMATE',
        minStockMilli: 10000,
        currentStockMilli: 5000,
        isStockTheoretical: false,
        isActive: true,
        createdAt: '2026-12-05T00:00:00Z',
        updatedAt: '2026-12-05T00:00:00Z',
      ),
      categoryName: 'Escritura',
      presentations: [],
    );

    const sampleSupplier = SupplierSummary(
      supplier: Supplier(
        id: 'sup-1',
        name: 'Papelera Andina',
        productLine: 'Papel y cartulinas',
        contactName: 'Ana Ríos',
        phone: null,
        notes: null,
        isActive: true,
        createdAt: '2026-12-05T00:00:00Z',
        updatedAt: '2026-12-05T00:00:00Z',
      ),
      lastPurchaseDate: '2026-12-05',
      purchaseCount: 1,
    );

    final sampleReconciliation = DailyClosureCalculator.reconcile(
      businessDate: formatIsoDate(DateTime.now()),
      declarationScope: null,
      declaredSalesCop4: 0,
      includedItemizedSalesCop4: 0,
      additionalItemizedSalesCop4: 0,
      knownCostRevenueCop4: 0,
      knownCostOfSalesCop4: 0,
      hasMissingItemCosts: false,
      expectedCashCop4: 0,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          lowStockCountProvider.overrideWith((ref) => Stream.value(1)),
          homeQuickLookupProductsProvider.overrideWith(
            (ref) => Stream.value([sampleProduct]),
          ),
          productSummariesProvider.overrideWith(
            (ref) => Stream.value([sampleProduct]),
          ),
          purchaseSummariesProvider.overrideWith(
            (ref) => Stream.value(const <PurchaseSummary>[]),
          ),
          supplierSummariesProvider.overrideWith(
            (ref) => Stream.value([sampleSupplier]),
          ),
          plannedShoppingListProvider.overrideWith(
            (ref) => Stream.value(const <ShoppingListEntry>[]),
          ),
          salesForSelectedDateProvider.overrideWith(
            (ref) => Stream.value(const <SaleSummary>[]),
          ),
          activeServicesProvider.overrideWith(
            (ref) => Stream.value(const <ServiceDefinition>[]),
          ),
          todayReconciliationProvider.overrideWith(
            (ref) => Stream.value(sampleReconciliation),
          ),
          dailyReconciliationProvider.overrideWith(
            (ref, date) => Stream.value(sampleReconciliation),
          ),
          expensesForSelectedMonthProvider.overrideWith(
            (ref) => Stream.value(const <ExpenseSummary>[]),
          ),
          expenseCategoriesProvider.overrideWith(
            (ref) => Stream.value(const <ExpenseCategory>[]),
          ),
          cashDrawerSummaryProvider.overrideWith(
            (ref) => Stream.value(
              CashDrawerSummary(
                date: formatIsoDate(DateTime.now()),
                expectedCashCop4: 0,
                openingFloatCop4: 0,
                salesCashInCop4: 0,
                otherCashInCop4: 0,
                cashOutCop4: 0,
                movements: const [],
              ),
            ),
          ),
          nequiLedgerSummaryProvider.overrideWith(
            (ref) => Stream.value(
              NequiLedgerSummary(
                date: formatIsoDate(DateTime.now()),
                businessSalesInCop4: 0,
                businessOutflowsCop4: 0,
                ownerFundsNetCop4: 0,
                pendingClassificationCount: 0,
                personalExcludedCount: 0,
                movements: const [],
              ),
            ),
          ),
          pendingOrdersCountProvider.overrideWith((ref) => Stream.value(1)),
          allOrdersProvider.overrideWith(
            (ref) => Stream.value([
              const OrderSummary(
                id: 'ord-1',
                operationKey: 'op-ord-1',
                orderKind: OrderKind.customJob,
                customerName: 'Ana López',
                contactRef: '3001234567',
                description: 'Anillado de guía escolar',
                dueDate: '2026-12-10',
                agreedPriceCop4: 150000000,
                status: OrderStatus.pending,
                createdAt: '2026-12-09T00:00:00Z',
                updatedAt: '2026-12-09T00:00:00Z',
              ),
              const OrderSummary(
                id: 'req-1',
                operationKey: 'op-req-1',
                orderKind: OrderKind.productRequest,
                customerName: 'Pedro Ruiz',
                description: 'Resma papel carta',
                status: OrderStatus.pending,
                createdAt: '2026-12-09T00:00:00Z',
                updatedAt: '2026-12-09T00:00:00Z',
              ),
            ]),
          ),
        ],
        child: const MiNegocioApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('MiNegocio'), findsOneWidget);
    expect(find.text('Punto de venta'), findsOneWidget);
    expect(find.text('1 producto'), findsOneWidget);
    expect(find.text('Consulta rápida de precios y ganancia'), findsOneWidget);
    expect(find.text('Conciliación del día'), findsOneWidget);
    expect(find.text('Encargos por entregar'), findsOneWidget);
    expect(find.text('Borrador escolar · Blanco'), findsOneWidget);
    expect(find.text('Modo local'), findsOneWidget);

    await tester.tap(find.text('Inventario').first);
    await tester.pumpAndSettle();

    expect(find.text('Productos de la papelería'), findsOneWidget);
    expect(find.text('Importar Excel'), findsOneWidget);
    expect(find.text('Nuevo producto'), findsOneWidget);

    await tester.tap(find.text('Compras y proveedores').first);
    await tester.pumpAndSettle();

    expect(find.text('Últimas compras'), findsOneWidget);
    expect(find.text('Registrar compra'), findsOneWidget);

    await tester.tap(find.text('Proveedores'));
    await tester.pumpAndSettle();
    expect(find.text('Papelera Andina'), findsOneWidget);

    await tester.tap(find.text('Lista de compras'));
    await tester.pumpAndSettle();
    expect(find.text('Sugerir faltantes'), findsOneWidget);

    await tester.tap(find.text('Ventas').first);
    await tester.pumpAndSettle();
    expect(find.text('Ventas del día'), findsNWidgets(2));
    expect(find.text('Conciliación del día'), findsOneWidget);
    expect(find.text('Servicios'), findsOneWidget);

    await tester.tap(find.text('Gastos').first);
    await tester.pumpAndSettle();
    expect(find.text('Gastos registrados'), findsOneWidget);
    expect(find.text('Registrar gasto'), findsOneWidget);

    await tester.tap(find.text('Caja').first);
    await tester.pumpAndSettle();
    expect(find.text('Movimientos de efectivo'), findsOneWidget);

    await tester.tap(find.text('Nequi personal y negocio'));
    await tester.pumpAndSettle();
    expect(find.text('Movimientos de Nequi'), findsOneWidget);

    await tester.tap(find.text('Encargos').first);
    await tester.pumpAndSettle();
    expect(find.text('Anillado de guía escolar'), findsOneWidget);
    expect(find.text('Nuevo encargo'), findsOneWidget);

    await tester.tap(find.textContaining('Solicitudes de surtido'));
    await tester.pumpAndSettle();
    expect(find.text('Resma papel carta'), findsOneWidget);
    expect(find.text('Enviar a lista de compras'), findsOneWidget);
  });
}
