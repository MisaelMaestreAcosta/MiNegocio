import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mi_negocio/app/app.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es_CO');
  });

  testWidgets('renders MiNegocio desktop shell with Spanish navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1248, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: MiNegocioApp()));
    await tester.pumpAndSettle();

    expect(find.text('MiNegocio'), findsOneWidget);
    expect(find.text('Punto de venta'), findsOneWidget);
    expect(find.text('Modo local'), findsOneWidget);
  });
}
