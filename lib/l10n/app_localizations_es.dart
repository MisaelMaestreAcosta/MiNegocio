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

  @override
  String get quickLookupTitle => 'Consulta rápida de precios y ganancia';

  @override
  String get quickLookupSubtitle =>
      'Busca un producto para ver si deja ganancia o pérdida antes de venderlo.';

  @override
  String get quickLookupHint => 'Buscar producto o categoría...';

  @override
  String get quickLookupEmpty =>
      'Aún no hay productos registrados. Agrega o importa tu inventario para consultar márgenes.';

  @override
  String get inventorySubtitle =>
      'Catálogo, existencias actuales y rentabilidad por producto · Valores en COP';

  @override
  String get kpiRegisteredProducts => 'Productos registrados';

  @override
  String get kpiAvailableUnits => 'Unidades disponibles';

  @override
  String get kpiBelowMinimum => 'Por debajo del mínimo';

  @override
  String get catalogTitle => 'Productos de la papelería';

  @override
  String get catalogSubtitle =>
      'Consulta existencias, costo unitario, ganancia por unidad y margen proyectado.';

  @override
  String get searchProductsHint => 'Buscar por nombre, variante o categoría...';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterLowStock => 'Por reponer';

  @override
  String get filterPendingCost => 'Costo pendiente';

  @override
  String get filterLossMargin => 'Con pérdida';

  @override
  String get actionExcelTemplate => 'Plantilla Excel';

  @override
  String get actionImportExcel => 'Importar Excel';

  @override
  String get actionPriceSimulator => 'Simular precio';

  @override
  String get actionNewProduct => 'Nuevo producto';

  @override
  String get colProduct => 'Producto';

  @override
  String get colCategory => 'Categoría';

  @override
  String get colStock => 'Existencias';

  @override
  String get colMinStock => 'Mínimo';

  @override
  String get colCost => 'Costo';

  @override
  String get colSalePrice => 'Precio de venta';

  @override
  String get colUnitProfit => 'Ganancia / u';

  @override
  String get colMargin => 'Margen %';

  @override
  String get colActions => 'Acciones';

  @override
  String get pendingCostLabel => 'Costo pendiente';

  @override
  String get lossBadgeLabel => 'Pérdida';

  @override
  String get restockBadgeLabel => 'Reponer';

  @override
  String get emptyCatalogMessage =>
      'No hay productos que coincidan con el filtro actual.';

  @override
  String get actionEdit => 'Editar producto';

  @override
  String get actionAdjustStock => 'Ajustar existencias';

  @override
  String get actionManagePresentations => 'Presentaciones';

  @override
  String get actionDeactivate => 'Desactivar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get saveAction => 'Guardar';

  @override
  String get closeAction => 'Cerrar';

  @override
  String get confirmAction => 'Confirmar';
}
