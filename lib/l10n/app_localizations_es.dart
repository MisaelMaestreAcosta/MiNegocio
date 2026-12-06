// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MiNegocio';

  @override
  String get defaultBusinessSubtitle => 'Papelería familiar';

  @override
  String get navHome => 'Inicio';

  @override
  String get navInventory => 'Inventario';

  @override
  String get navSales => 'Ventas';

  @override
  String get navPurchases => 'Compras y proveedores';

  @override
  String get navExpenses => 'Gastos';

  @override
  String get navProfitAndLoss => 'Ganancias y pérdidas';

  @override
  String get navCash => 'Caja';

  @override
  String get navOrders => 'Encargos';

  @override
  String get navSettings => 'Configuración';

  @override
  String get localModeTitle => 'Modo local';

  @override
  String get localModeSubtitle => 'En este equipo';

  @override
  String get practiceModeTitle => 'Modo práctica';

  @override
  String get practiceModeSubtitle => 'Datos de prueba';

  @override
  String get toggleThemeTooltip => 'Cambiar tema claro/oscuro';

  @override
  String get homeGreeting =>
      'Así va tu papelería. Consulta precios, márgenes y el movimiento diario sin conexión.';

  @override
  String get posCardTitle => 'Punto de venta';

  @override
  String get posCardSubtitle => 'Registra una venta del mostrador.';

  @override
  String get newSaleAction => 'Nueva venta';

  @override
  String get restockCardTitle => 'Productos por reponer';

  @override
  String get reviewInventoryAction => 'Revisar existencias';

  @override
  String get moduleInProgressMessage =>
      'Módulo preparado para implementación incremental.';
}
