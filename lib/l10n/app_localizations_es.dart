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

  @override
  String get purchasesTabPurchases => 'Compras';

  @override
  String get purchasesTabSuppliers => 'Proveedores';

  @override
  String get purchasesTabShoppingList => 'Lista de compras';

  @override
  String get purchasesSubtitle =>
      'Mercancía recibida y distribuidores de la papelería · Valores en COP';

  @override
  String get suppliersSubtitle =>
      'Directorio de distribuidores de la papelería.';

  @override
  String get shoppingListSubtitle =>
      'Planificación de reposición mensual y control contra presupuesto · Valores en COP';

  @override
  String get latestPurchasesTitle => 'Últimas compras';

  @override
  String get latestPurchasesHint =>
      'Los importes corresponden a mercancía que ingresó al inventario.';

  @override
  String get consultInventoryLink => 'Consultar inventario';

  @override
  String get actionRegisterPurchase => 'Registrar compra';

  @override
  String get actionNewSupplier => 'Nuevo proveedor';

  @override
  String get actionSuggestLowStock => 'Sugerir faltantes';

  @override
  String get actionAddToShoppingList => 'Agregar a lista';

  @override
  String get actionConvertListToPurchase => 'Registrar compra desde lista';

  @override
  String get colDate => 'Fecha';

  @override
  String get colSupplier => 'Proveedor';

  @override
  String get colReceivedMerchandise => 'Mercancía recibida';

  @override
  String get colUnits => 'Unidades';

  @override
  String get colPayment => 'Pago';

  @override
  String get colTotal => 'Total';

  @override
  String get colSupplierName => 'Nombre';

  @override
  String get colProductLine => 'Línea de productos';

  @override
  String get colContact => 'Contacto';

  @override
  String get colLastPurchase => 'Última compra';

  @override
  String get emptyPurchasesMessage =>
      'Aún no has registrado compras. Usa «Registrar compra» para ingresar mercancía y actualizar costos.';

  @override
  String get emptySuppliersMessage =>
      'Aún no tienes proveedores registrados. Agrega tus mayoristas habituales.';

  @override
  String get emptyShoppingListMessage =>
      'Tu lista de compras está vacía. Usa «Sugerir faltantes» o agrega artículos manualmente.';

  @override
  String get salesSubtitle =>
      'Movimientos del mostrador, servicios y devoluciones · Valores en COP';

  @override
  String get actionServicesCatalog => 'Servicios';

  @override
  String get kpiTodaySales => 'Ventas del día';

  @override
  String get kpiCashSales => 'En efectivo';

  @override
  String get kpiNequiSales => 'Por Nequi / transferencia';

  @override
  String get salesTableTitle => 'Ventas del día';

  @override
  String get colTime => 'Hora';

  @override
  String get colReceipt => 'Comprobante';

  @override
  String get colDescription => 'Descripción';

  @override
  String get colStatus => 'Estado';

  @override
  String get emptySalesMessage =>
      'Aún no hay ventas detalladas registradas para esta fecha. Usa «Nueva venta» para empezar.';

  @override
  String get actionViewDetail => 'Ver detalle';

  @override
  String get actionReturnOrExchange => 'Devolución / cambio';

  @override
  String get actionCloseDay => 'Cerrar el día';

  @override
  String get actionReopenClosure => 'Corregir cierre';

  @override
  String get closureCardTitle => 'Conciliación del día';

  @override
  String get closureStatusNoInfo => 'Sin información';

  @override
  String get closureStatusOpen => 'Jornada abierta';

  @override
  String get closureStatusPartial => 'Cierre parcial';

  @override
  String get closureStatusComplete => 'Día completo';

  @override
  String get closureStatusZeroConfirmed => 'Cero ventas confirmadas';

  @override
  String get closureStatusDiscrepancy => 'Discrepancia por revisar';

  @override
  String get expensesSubtitle =>
      'Gastos del negocio y recibos compartidos con vivienda · Valores en COP';

  @override
  String get actionExpenseCategories => 'Categorías';

  @override
  String get actionRegisterExpense => 'Registrar gasto';

  @override
  String get kpiMonthExpenses => 'Gastos del negocio (mes)';

  @override
  String get kpiSharedExpenses => 'Porción compartidos';

  @override
  String get kpiPendingAllocation => 'Pendientes de reparto';

  @override
  String get expensesTableTitle => 'Gastos registrados';

  @override
  String get expensesTableSubtitle =>
      'Ordenados del más reciente al más antiguo.';

  @override
  String get seeProfitEffectLink => 'Ver efecto en la ganancia';

  @override
  String get emptyExpensesMessage =>
      'Aún no hay gastos registrados para este mes.';

  @override
  String get cashSubtitle =>
      'Control de efectivo en gaveta y conciliación de Nequi · Valores en COP';

  @override
  String get cashTabDrawer => 'Efectivo en caja';

  @override
  String get cashTabNequi => 'Nequi personal y negocio';

  @override
  String get actionCashFloatOrContribution => 'Base / Aporte';

  @override
  String get actionOwnerWithdrawal => 'Retiro';

  @override
  String get actionTransferBetweenAccounts => 'Traslado Caja ↔ Nequi';

  @override
  String get actionRecordNequiMovement => 'Registrar movimiento Nequi';

  @override
  String get kpiExpectedCash => 'Efectivo esperado';

  @override
  String get kpiCashIn => 'Entradas de efectivo';

  @override
  String get kpiCashOut => 'Salidas de efectivo';

  @override
  String get cashMovementsTitle => 'Movimientos de efectivo';

  @override
  String get seeCounterSalesLink => 'Ver ventas del mostrador';

  @override
  String get kpiNequiCommercialSales => 'Cobros comerciales Nequi';

  @override
  String get kpiNequiBusinessOutflows => 'Salidas negocio Nequi';

  @override
  String get kpiNequiPendingReview => 'Pendientes por revisar';

  @override
  String get ordersSubtitle =>
      'Encargos personalizados por WhatsApp y solicitudes de surtido · Valores en COP';

  @override
  String get ordersTabCustomJobs => 'Encargos WhatsApp';

  @override
  String get ordersTabProductRequests => 'Solicitudes de surtido';

  @override
  String get actionNewOrder => 'Nuevo encargo';

  @override
  String get actionNewProductRequest => 'Nueva solicitud';

  @override
  String get kpiPendingOrders => 'Encargos pendientes';

  @override
  String get kpiReadyOrders => 'Listos por entregar';

  @override
  String get kpiDueTodayOrders => 'Para entregar hoy';

  @override
  String get kpiActiveRequests => 'Solicitudes activas';

  @override
  String get ordersSearchHint =>
      'Buscar por cliente, teléfono o descripción...';

  @override
  String get emptyOrdersMessage =>
      'Aún no hay encargos registrados. Usa «Nuevo encargo» para anotar trabajos de WhatsApp.';

  @override
  String get emptyRequestsMessage =>
      'No hay solicitudes de surtido anotadas. Registra aquí lo que pidan los clientes.';

  @override
  String get actionDeliverAndCharge => 'Entregar y cobrar';

  @override
  String get actionMarkReady => 'Marcar listo';

  @override
  String get actionReopenOrder => 'Volver a pendiente';

  @override
  String get actionCancelOrder => 'Cancelar';

  @override
  String get actionSendToShoppingList => 'Enviar a lista de compras';

  @override
  String get homePendingOrdersTitle => 'Encargos por entregar';

  @override
  String get homeReviewOrdersAction => 'Ver encargos';

  @override
  String get reportsSubtitle =>
      'Rentabilidad real, gastos del negocio, flujo de caja y rankings comerciales · Valores en COP';

  @override
  String get actionExportCsv => 'Exportar CSV';

  @override
  String get actionExportPdf => 'Exportar PDF';

  @override
  String get kpiEffectiveSales => 'Ventas efectivas';

  @override
  String get kpiSupportedGrossProfit => 'Ganancia bruta sustentada';

  @override
  String get kpiBusinessExpenses => 'Gastos del negocio';

  @override
  String get kpiEstimatedNetProfit => 'Ganancia neta estimada';

  @override
  String get reportsStatementTitle => 'Estado de resultados (P&G)';

  @override
  String get reportsCashVsProfitTitle =>
      'Efectivo y activos (separado de la ganancia)';

  @override
  String get reportsExpensesByCategoryTitle => 'Gastos por categoría';

  @override
  String get reportsTopItemsTitle => 'Más vendidos';

  @override
  String get reportsMostProfitableTitle => 'Más rentables';

  @override
  String get reportsDailyBreakdownTitle => 'Comportamiento diario';

  @override
  String get reportsServicesPerformanceTitle => 'Rendimiento de servicios';

  @override
  String get reportsInventoryAssetTitle => 'Valor del inventario activo';

  @override
  String get reportsNoDataMessage =>
      'Aún no hay ventas ni movimientos suficientes en el período seleccionado.';

  @override
  String get settingsSubtitle =>
      'Perfil del establecimiento, modo práctica, seguridad por PIN y copias de seguridad locales';

  @override
  String get settingsBusinessSection => 'Negocio y apariencia';

  @override
  String get settingsModeSection => 'Modo de operación (Local vs Práctica)';

  @override
  String get settingsBackupsSection => 'Copias de seguridad y restauración';

  @override
  String get settingsSecuritySection => 'Seguridad y roles';

  @override
  String get settingsAuditSection => 'Bitácora de auditoría reciente';

  @override
  String get actionSaveProfile => 'Guardar configuración';

  @override
  String get actionCreateBackup => 'Crear respaldo ahora';

  @override
  String get actionRestoreBackup => 'Restaurar desde archivo';

  @override
  String get actionVerifyBackup => 'Verificar integridad';

  @override
  String get actionSeedPractice => 'Cargar datos de ejemplo';

  @override
  String get actionResetPractice => 'Reiniciar base de práctica';

  @override
  String get actionConfigurePin => 'Configurar PIN';

  @override
  String get actionSwitchRole => 'Cambiar rol';
}
