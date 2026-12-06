import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/app/app.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es_CO');
  });

  testWidgets('renders MiNegocio desktop shell and navigates to Inventory', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1248, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final sampleProduct = ProductSummary(
      product: const Product(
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
      presentations: const [],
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
        ],
        child: const MiNegocioApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('MiNegocio'), findsOneWidget);
    expect(find.text('Punto de venta'), findsOneWidget);
    expect(find.text('1 producto'), findsOneWidget);
    expect(find.text('Consulta rápida de precios y ganancia'), findsOneWidget);
    expect(find.text('Borrador escolar · Blanco'), findsOneWidget);
    expect(find.text('Modo local'), findsOneWidget);

    await tester.tap(find.text('Inventario').first);
    await tester.pumpAndSettle();

    expect(find.text('Productos de la papelería'), findsOneWidget);
    expect(find.text('Importar Excel'), findsOneWidget);
    expect(find.text('Nuevo producto'), findsOneWidget);
    expect(find.text('Borrador escolar · Blanco'), findsOneWidget);
    expect(find.text('Reponer'), findsOneWidget);
  });
}
