import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'MiNegocio'**
  String get appTitle;

  /// No description provided for @defaultBusinessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Papelería familiar'**
  String get defaultBusinessSubtitle;

  /// No description provided for @navHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navHome;

  /// No description provided for @navInventory.
  ///
  /// In es, this message translates to:
  /// **'Inventario'**
  String get navInventory;

  /// No description provided for @navSales.
  ///
  /// In es, this message translates to:
  /// **'Ventas'**
  String get navSales;

  /// No description provided for @navPurchases.
  ///
  /// In es, this message translates to:
  /// **'Compras y proveedores'**
  String get navPurchases;

  /// No description provided for @navExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get navExpenses;

  /// No description provided for @navProfitAndLoss.
  ///
  /// In es, this message translates to:
  /// **'Ganancias y pérdidas'**
  String get navProfitAndLoss;

  /// No description provided for @navCash.
  ///
  /// In es, this message translates to:
  /// **'Caja'**
  String get navCash;

  /// No description provided for @navOrders.
  ///
  /// In es, this message translates to:
  /// **'Encargos'**
  String get navOrders;

  /// No description provided for @navSettings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get navSettings;

  /// No description provided for @localModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo local'**
  String get localModeTitle;

  /// No description provided for @localModeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'En este equipo'**
  String get localModeSubtitle;

  /// No description provided for @practiceModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo práctica'**
  String get practiceModeTitle;

  /// No description provided for @practiceModeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Datos de prueba'**
  String get practiceModeSubtitle;

  /// No description provided for @toggleThemeTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cambiar tema claro/oscuro'**
  String get toggleThemeTooltip;

  /// No description provided for @homeGreeting.
  ///
  /// In es, this message translates to:
  /// **'Así va tu papelería. Consulta precios, márgenes y el movimiento diario sin conexión.'**
  String get homeGreeting;

  /// No description provided for @posCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Punto de venta'**
  String get posCardTitle;

  /// No description provided for @posCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Registra una venta del mostrador.'**
  String get posCardSubtitle;

  /// No description provided for @newSaleAction.
  ///
  /// In es, this message translates to:
  /// **'Nueva venta'**
  String get newSaleAction;

  /// No description provided for @restockCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Productos por reponer'**
  String get restockCardTitle;

  /// No description provided for @reviewInventoryAction.
  ///
  /// In es, this message translates to:
  /// **'Revisar existencias'**
  String get reviewInventoryAction;

  /// No description provided for @moduleInProgressMessage.
  ///
  /// In es, this message translates to:
  /// **'Módulo preparado para implementación incremental.'**
  String get moduleInProgressMessage;

  /// No description provided for @quickLookupTitle.
  ///
  /// In es, this message translates to:
  /// **'Consulta rápida de precios y ganancia'**
  String get quickLookupTitle;

  /// No description provided for @quickLookupSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Busca un producto para ver si deja ganancia o pérdida antes de venderlo.'**
  String get quickLookupSubtitle;

  /// No description provided for @quickLookupHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar producto o categoría...'**
  String get quickLookupHint;

  /// No description provided for @quickLookupEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay productos registrados. Agrega o importa tu inventario para consultar márgenes.'**
  String get quickLookupEmpty;

  /// No description provided for @inventorySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Catálogo, existencias actuales y rentabilidad por producto · Valores en COP'**
  String get inventorySubtitle;

  /// No description provided for @kpiRegisteredProducts.
  ///
  /// In es, this message translates to:
  /// **'Productos registrados'**
  String get kpiRegisteredProducts;

  /// No description provided for @kpiAvailableUnits.
  ///
  /// In es, this message translates to:
  /// **'Unidades disponibles'**
  String get kpiAvailableUnits;

  /// No description provided for @kpiBelowMinimum.
  ///
  /// In es, this message translates to:
  /// **'Por debajo del mínimo'**
  String get kpiBelowMinimum;

  /// No description provided for @catalogTitle.
  ///
  /// In es, this message translates to:
  /// **'Productos de la papelería'**
  String get catalogTitle;

  /// No description provided for @catalogSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Consulta existencias, costo unitario, ganancia por unidad y margen proyectado.'**
  String get catalogSubtitle;

  /// No description provided for @searchProductsHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre, variante o categoría...'**
  String get searchProductsHint;

  /// No description provided for @filterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get filterAll;

  /// No description provided for @filterLowStock.
  ///
  /// In es, this message translates to:
  /// **'Por reponer'**
  String get filterLowStock;

  /// No description provided for @filterPendingCost.
  ///
  /// In es, this message translates to:
  /// **'Costo pendiente'**
  String get filterPendingCost;

  /// No description provided for @filterLossMargin.
  ///
  /// In es, this message translates to:
  /// **'Con pérdida'**
  String get filterLossMargin;

  /// No description provided for @actionExcelTemplate.
  ///
  /// In es, this message translates to:
  /// **'Plantilla Excel'**
  String get actionExcelTemplate;

  /// No description provided for @actionImportExcel.
  ///
  /// In es, this message translates to:
  /// **'Importar Excel'**
  String get actionImportExcel;

  /// No description provided for @actionPriceSimulator.
  ///
  /// In es, this message translates to:
  /// **'Simular precio'**
  String get actionPriceSimulator;

  /// No description provided for @actionNewProduct.
  ///
  /// In es, this message translates to:
  /// **'Nuevo producto'**
  String get actionNewProduct;

  /// No description provided for @colProduct.
  ///
  /// In es, this message translates to:
  /// **'Producto'**
  String get colProduct;

  /// No description provided for @colCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get colCategory;

  /// No description provided for @colStock.
  ///
  /// In es, this message translates to:
  /// **'Existencias'**
  String get colStock;

  /// No description provided for @colMinStock.
  ///
  /// In es, this message translates to:
  /// **'Mínimo'**
  String get colMinStock;

  /// No description provided for @colCost.
  ///
  /// In es, this message translates to:
  /// **'Costo'**
  String get colCost;

  /// No description provided for @colSalePrice.
  ///
  /// In es, this message translates to:
  /// **'Precio de venta'**
  String get colSalePrice;

  /// No description provided for @colUnitProfit.
  ///
  /// In es, this message translates to:
  /// **'Ganancia / u'**
  String get colUnitProfit;

  /// No description provided for @colMargin.
  ///
  /// In es, this message translates to:
  /// **'Margen %'**
  String get colMargin;

  /// No description provided for @colActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones'**
  String get colActions;

  /// No description provided for @pendingCostLabel.
  ///
  /// In es, this message translates to:
  /// **'Costo pendiente'**
  String get pendingCostLabel;

  /// No description provided for @lossBadgeLabel.
  ///
  /// In es, this message translates to:
  /// **'Pérdida'**
  String get lossBadgeLabel;

  /// No description provided for @restockBadgeLabel.
  ///
  /// In es, this message translates to:
  /// **'Reponer'**
  String get restockBadgeLabel;

  /// No description provided for @emptyCatalogMessage.
  ///
  /// In es, this message translates to:
  /// **'No hay productos que coincidan con el filtro actual.'**
  String get emptyCatalogMessage;

  /// No description provided for @actionEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar producto'**
  String get actionEdit;

  /// No description provided for @actionAdjustStock.
  ///
  /// In es, this message translates to:
  /// **'Ajustar existencias'**
  String get actionAdjustStock;

  /// No description provided for @actionManagePresentations.
  ///
  /// In es, this message translates to:
  /// **'Presentaciones'**
  String get actionManagePresentations;

  /// No description provided for @actionDeactivate.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get actionDeactivate;

  /// No description provided for @cancelAction.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelAction;

  /// No description provided for @saveAction.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get saveAction;

  /// No description provided for @closeAction.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get closeAction;

  /// No description provided for @confirmAction.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirmAction;

  /// No description provided for @purchasesTabPurchases.
  ///
  /// In es, this message translates to:
  /// **'Compras'**
  String get purchasesTabPurchases;

  /// No description provided for @purchasesTabSuppliers.
  ///
  /// In es, this message translates to:
  /// **'Proveedores'**
  String get purchasesTabSuppliers;

  /// No description provided for @purchasesTabShoppingList.
  ///
  /// In es, this message translates to:
  /// **'Lista de compras'**
  String get purchasesTabShoppingList;

  /// No description provided for @purchasesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mercancía recibida y distribuidores de la papelería · Valores en COP'**
  String get purchasesSubtitle;

  /// No description provided for @suppliersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Directorio de distribuidores de la papelería.'**
  String get suppliersSubtitle;

  /// No description provided for @shoppingListSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Planificación de reposición mensual y control contra presupuesto · Valores en COP'**
  String get shoppingListSubtitle;

  /// No description provided for @latestPurchasesTitle.
  ///
  /// In es, this message translates to:
  /// **'Últimas compras'**
  String get latestPurchasesTitle;

  /// No description provided for @latestPurchasesHint.
  ///
  /// In es, this message translates to:
  /// **'Los importes corresponden a mercancía que ingresó al inventario.'**
  String get latestPurchasesHint;

  /// No description provided for @consultInventoryLink.
  ///
  /// In es, this message translates to:
  /// **'Consultar inventario'**
  String get consultInventoryLink;

  /// No description provided for @actionRegisterPurchase.
  ///
  /// In es, this message translates to:
  /// **'Registrar compra'**
  String get actionRegisterPurchase;

  /// No description provided for @actionNewSupplier.
  ///
  /// In es, this message translates to:
  /// **'Nuevo proveedor'**
  String get actionNewSupplier;

  /// No description provided for @actionSuggestLowStock.
  ///
  /// In es, this message translates to:
  /// **'Sugerir faltantes'**
  String get actionSuggestLowStock;

  /// No description provided for @actionAddToShoppingList.
  ///
  /// In es, this message translates to:
  /// **'Agregar a lista'**
  String get actionAddToShoppingList;

  /// No description provided for @actionConvertListToPurchase.
  ///
  /// In es, this message translates to:
  /// **'Registrar compra desde lista'**
  String get actionConvertListToPurchase;

  /// No description provided for @colDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get colDate;

  /// No description provided for @colSupplier.
  ///
  /// In es, this message translates to:
  /// **'Proveedor'**
  String get colSupplier;

  /// No description provided for @colReceivedMerchandise.
  ///
  /// In es, this message translates to:
  /// **'Mercancía recibida'**
  String get colReceivedMerchandise;

  /// No description provided for @colUnits.
  ///
  /// In es, this message translates to:
  /// **'Unidades'**
  String get colUnits;

  /// No description provided for @colPayment.
  ///
  /// In es, this message translates to:
  /// **'Pago'**
  String get colPayment;

  /// No description provided for @colTotal.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get colTotal;

  /// No description provided for @colSupplierName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get colSupplierName;

  /// No description provided for @colProductLine.
  ///
  /// In es, this message translates to:
  /// **'Línea de productos'**
  String get colProductLine;

  /// No description provided for @colContact.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get colContact;

  /// No description provided for @colLastPurchase.
  ///
  /// In es, this message translates to:
  /// **'Última compra'**
  String get colLastPurchase;

  /// No description provided for @emptyPurchasesMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no has registrado compras. Usa «Registrar compra» para ingresar mercancía y actualizar costos.'**
  String get emptyPurchasesMessage;

  /// No description provided for @emptySuppliersMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes proveedores registrados. Agrega tus mayoristas habituales.'**
  String get emptySuppliersMessage;

  /// No description provided for @emptyShoppingListMessage.
  ///
  /// In es, this message translates to:
  /// **'Tu lista de compras está vacía. Usa «Sugerir faltantes» o agrega artículos manualmente.'**
  String get emptyShoppingListMessage;

  /// No description provided for @salesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Movimientos del mostrador, servicios y devoluciones · Valores en COP'**
  String get salesSubtitle;

  /// No description provided for @actionServicesCatalog.
  ///
  /// In es, this message translates to:
  /// **'Servicios'**
  String get actionServicesCatalog;

  /// No description provided for @kpiTodaySales.
  ///
  /// In es, this message translates to:
  /// **'Ventas del día'**
  String get kpiTodaySales;

  /// No description provided for @kpiCashSales.
  ///
  /// In es, this message translates to:
  /// **'En efectivo'**
  String get kpiCashSales;

  /// No description provided for @kpiNequiSales.
  ///
  /// In es, this message translates to:
  /// **'Por Nequi / transferencia'**
  String get kpiNequiSales;

  /// No description provided for @salesTableTitle.
  ///
  /// In es, this message translates to:
  /// **'Ventas del día'**
  String get salesTableTitle;

  /// No description provided for @colTime.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get colTime;

  /// No description provided for @colReceipt.
  ///
  /// In es, this message translates to:
  /// **'Comprobante'**
  String get colReceipt;

  /// No description provided for @colDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get colDescription;

  /// No description provided for @colStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get colStatus;

  /// No description provided for @emptySalesMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay ventas detalladas registradas para esta fecha. Usa «Nueva venta» para empezar.'**
  String get emptySalesMessage;

  /// No description provided for @actionViewDetail.
  ///
  /// In es, this message translates to:
  /// **'Ver detalle'**
  String get actionViewDetail;

  /// No description provided for @actionReturnOrExchange.
  ///
  /// In es, this message translates to:
  /// **'Devolución / cambio'**
  String get actionReturnOrExchange;

  /// No description provided for @actionCloseDay.
  ///
  /// In es, this message translates to:
  /// **'Cerrar el día'**
  String get actionCloseDay;

  /// No description provided for @actionReopenClosure.
  ///
  /// In es, this message translates to:
  /// **'Corregir cierre'**
  String get actionReopenClosure;

  /// No description provided for @closureCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Conciliación del día'**
  String get closureCardTitle;

  /// No description provided for @closureStatusNoInfo.
  ///
  /// In es, this message translates to:
  /// **'Sin información'**
  String get closureStatusNoInfo;

  /// No description provided for @closureStatusOpen.
  ///
  /// In es, this message translates to:
  /// **'Jornada abierta'**
  String get closureStatusOpen;

  /// No description provided for @closureStatusPartial.
  ///
  /// In es, this message translates to:
  /// **'Cierre parcial'**
  String get closureStatusPartial;

  /// No description provided for @closureStatusComplete.
  ///
  /// In es, this message translates to:
  /// **'Día completo'**
  String get closureStatusComplete;

  /// No description provided for @closureStatusZeroConfirmed.
  ///
  /// In es, this message translates to:
  /// **'Cero ventas confirmadas'**
  String get closureStatusZeroConfirmed;

  /// No description provided for @closureStatusDiscrepancy.
  ///
  /// In es, this message translates to:
  /// **'Discrepancia por revisar'**
  String get closureStatusDiscrepancy;

  /// No description provided for @expensesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos del negocio y recibos compartidos con vivienda · Valores en COP'**
  String get expensesSubtitle;

  /// No description provided for @actionExpenseCategories.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get actionExpenseCategories;

  /// No description provided for @actionRegisterExpense.
  ///
  /// In es, this message translates to:
  /// **'Registrar gasto'**
  String get actionRegisterExpense;

  /// No description provided for @kpiMonthExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos del negocio (mes)'**
  String get kpiMonthExpenses;

  /// No description provided for @kpiSharedExpenses.
  ///
  /// In es, this message translates to:
  /// **'Porción compartidos'**
  String get kpiSharedExpenses;

  /// No description provided for @kpiPendingAllocation.
  ///
  /// In es, this message translates to:
  /// **'Pendientes de reparto'**
  String get kpiPendingAllocation;

  /// No description provided for @expensesTableTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos registrados'**
  String get expensesTableTitle;

  /// No description provided for @expensesTableSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ordenados del más reciente al más antiguo.'**
  String get expensesTableSubtitle;

  /// No description provided for @seeProfitEffectLink.
  ///
  /// In es, this message translates to:
  /// **'Ver efecto en la ganancia'**
  String get seeProfitEffectLink;

  /// No description provided for @emptyExpensesMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay gastos registrados para este mes.'**
  String get emptyExpensesMessage;

  /// No description provided for @cashSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Control de efectivo en gaveta y conciliación de Nequi · Valores en COP'**
  String get cashSubtitle;

  /// No description provided for @cashTabDrawer.
  ///
  /// In es, this message translates to:
  /// **'Efectivo en caja'**
  String get cashTabDrawer;

  /// No description provided for @cashTabNequi.
  ///
  /// In es, this message translates to:
  /// **'Nequi personal y negocio'**
  String get cashTabNequi;

  /// No description provided for @actionCashFloatOrContribution.
  ///
  /// In es, this message translates to:
  /// **'Base / Aporte'**
  String get actionCashFloatOrContribution;

  /// No description provided for @actionOwnerWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Retiro'**
  String get actionOwnerWithdrawal;

  /// No description provided for @actionTransferBetweenAccounts.
  ///
  /// In es, this message translates to:
  /// **'Traslado Caja ↔ Nequi'**
  String get actionTransferBetweenAccounts;

  /// No description provided for @actionRecordNequiMovement.
  ///
  /// In es, this message translates to:
  /// **'Registrar movimiento Nequi'**
  String get actionRecordNequiMovement;

  /// No description provided for @kpiExpectedCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo esperado'**
  String get kpiExpectedCash;

  /// No description provided for @kpiCashIn.
  ///
  /// In es, this message translates to:
  /// **'Entradas de efectivo'**
  String get kpiCashIn;

  /// No description provided for @kpiCashOut.
  ///
  /// In es, this message translates to:
  /// **'Salidas de efectivo'**
  String get kpiCashOut;

  /// No description provided for @cashMovementsTitle.
  ///
  /// In es, this message translates to:
  /// **'Movimientos de efectivo'**
  String get cashMovementsTitle;

  /// No description provided for @seeCounterSalesLink.
  ///
  /// In es, this message translates to:
  /// **'Ver ventas del mostrador'**
  String get seeCounterSalesLink;

  /// No description provided for @kpiNequiCommercialSales.
  ///
  /// In es, this message translates to:
  /// **'Cobros comerciales Nequi'**
  String get kpiNequiCommercialSales;

  /// No description provided for @kpiNequiBusinessOutflows.
  ///
  /// In es, this message translates to:
  /// **'Salidas negocio Nequi'**
  String get kpiNequiBusinessOutflows;

  /// No description provided for @kpiNequiPendingReview.
  ///
  /// In es, this message translates to:
  /// **'Pendientes por revisar'**
  String get kpiNequiPendingReview;

  /// No description provided for @ordersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Encargos personalizados por WhatsApp y solicitudes de surtido · Valores en COP'**
  String get ordersSubtitle;

  /// No description provided for @ordersTabCustomJobs.
  ///
  /// In es, this message translates to:
  /// **'Encargos WhatsApp'**
  String get ordersTabCustomJobs;

  /// No description provided for @ordersTabProductRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de surtido'**
  String get ordersTabProductRequests;

  /// No description provided for @actionNewOrder.
  ///
  /// In es, this message translates to:
  /// **'Nuevo encargo'**
  String get actionNewOrder;

  /// No description provided for @actionNewProductRequest.
  ///
  /// In es, this message translates to:
  /// **'Nueva solicitud'**
  String get actionNewProductRequest;

  /// No description provided for @kpiPendingOrders.
  ///
  /// In es, this message translates to:
  /// **'Encargos pendientes'**
  String get kpiPendingOrders;

  /// No description provided for @kpiReadyOrders.
  ///
  /// In es, this message translates to:
  /// **'Listos por entregar'**
  String get kpiReadyOrders;

  /// No description provided for @kpiDueTodayOrders.
  ///
  /// In es, this message translates to:
  /// **'Para entregar hoy'**
  String get kpiDueTodayOrders;

  /// No description provided for @kpiActiveRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes activas'**
  String get kpiActiveRequests;

  /// No description provided for @ordersSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por cliente, teléfono o descripción...'**
  String get ordersSearchHint;

  /// No description provided for @emptyOrdersMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay encargos registrados. Usa «Nuevo encargo» para anotar trabajos de WhatsApp.'**
  String get emptyOrdersMessage;

  /// No description provided for @emptyRequestsMessage.
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes de surtido anotadas. Registra aquí lo que pidan los clientes.'**
  String get emptyRequestsMessage;

  /// No description provided for @actionDeliverAndCharge.
  ///
  /// In es, this message translates to:
  /// **'Entregar y cobrar'**
  String get actionDeliverAndCharge;

  /// No description provided for @actionMarkReady.
  ///
  /// In es, this message translates to:
  /// **'Marcar listo'**
  String get actionMarkReady;

  /// No description provided for @actionReopenOrder.
  ///
  /// In es, this message translates to:
  /// **'Volver a pendiente'**
  String get actionReopenOrder;

  /// No description provided for @actionCancelOrder.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get actionCancelOrder;

  /// No description provided for @actionSendToShoppingList.
  ///
  /// In es, this message translates to:
  /// **'Enviar a lista de compras'**
  String get actionSendToShoppingList;

  /// No description provided for @homePendingOrdersTitle.
  ///
  /// In es, this message translates to:
  /// **'Encargos por entregar'**
  String get homePendingOrdersTitle;

  /// No description provided for @homeReviewOrdersAction.
  ///
  /// In es, this message translates to:
  /// **'Ver encargos'**
  String get homeReviewOrdersAction;

  /// No description provided for @reportsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Rentabilidad real, gastos del negocio, flujo de caja y rankings comerciales · Valores en COP'**
  String get reportsSubtitle;

  /// No description provided for @actionExportCsv.
  ///
  /// In es, this message translates to:
  /// **'Exportar CSV'**
  String get actionExportCsv;

  /// No description provided for @actionExportPdf.
  ///
  /// In es, this message translates to:
  /// **'Exportar PDF'**
  String get actionExportPdf;

  /// No description provided for @kpiEffectiveSales.
  ///
  /// In es, this message translates to:
  /// **'Ventas efectivas'**
  String get kpiEffectiveSales;

  /// No description provided for @kpiSupportedGrossProfit.
  ///
  /// In es, this message translates to:
  /// **'Ganancia bruta sustentada'**
  String get kpiSupportedGrossProfit;

  /// No description provided for @kpiBusinessExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos del negocio'**
  String get kpiBusinessExpenses;

  /// No description provided for @kpiEstimatedNetProfit.
  ///
  /// In es, this message translates to:
  /// **'Ganancia neta estimada'**
  String get kpiEstimatedNetProfit;

  /// No description provided for @reportsStatementTitle.
  ///
  /// In es, this message translates to:
  /// **'Estado de resultados (P&G)'**
  String get reportsStatementTitle;

  /// No description provided for @reportsCashVsProfitTitle.
  ///
  /// In es, this message translates to:
  /// **'Efectivo y activos (separado de la ganancia)'**
  String get reportsCashVsProfitTitle;

  /// No description provided for @reportsExpensesByCategoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos por categoría'**
  String get reportsExpensesByCategoryTitle;

  /// No description provided for @reportsTopItemsTitle.
  ///
  /// In es, this message translates to:
  /// **'Más vendidos'**
  String get reportsTopItemsTitle;

  /// No description provided for @reportsMostProfitableTitle.
  ///
  /// In es, this message translates to:
  /// **'Más rentables'**
  String get reportsMostProfitableTitle;

  /// No description provided for @reportsDailyBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'Comportamiento diario'**
  String get reportsDailyBreakdownTitle;

  /// No description provided for @reportsServicesPerformanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Rendimiento de servicios'**
  String get reportsServicesPerformanceTitle;

  /// No description provided for @reportsInventoryAssetTitle.
  ///
  /// In es, this message translates to:
  /// **'Valor del inventario activo'**
  String get reportsInventoryAssetTitle;

  /// No description provided for @reportsNoDataMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay ventas ni movimientos suficientes en el período seleccionado.'**
  String get reportsNoDataMessage;

  /// No description provided for @settingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Perfil del establecimiento, modo práctica, seguridad por PIN y copias de seguridad locales'**
  String get settingsSubtitle;

  /// No description provided for @settingsBusinessSection.
  ///
  /// In es, this message translates to:
  /// **'Negocio y apariencia'**
  String get settingsBusinessSection;

  /// No description provided for @settingsModeSection.
  ///
  /// In es, this message translates to:
  /// **'Modo de operación (Local vs Práctica)'**
  String get settingsModeSection;

  /// No description provided for @settingsBackupsSection.
  ///
  /// In es, this message translates to:
  /// **'Copias de seguridad y restauración'**
  String get settingsBackupsSection;

  /// No description provided for @settingsSecuritySection.
  ///
  /// In es, this message translates to:
  /// **'Seguridad y roles'**
  String get settingsSecuritySection;

  /// No description provided for @settingsAuditSection.
  ///
  /// In es, this message translates to:
  /// **'Bitácora de auditoría reciente'**
  String get settingsAuditSection;

  /// No description provided for @actionSaveProfile.
  ///
  /// In es, this message translates to:
  /// **'Guardar configuración'**
  String get actionSaveProfile;

  /// No description provided for @actionCreateBackup.
  ///
  /// In es, this message translates to:
  /// **'Crear respaldo ahora'**
  String get actionCreateBackup;

  /// No description provided for @actionRestoreBackup.
  ///
  /// In es, this message translates to:
  /// **'Restaurar desde archivo'**
  String get actionRestoreBackup;

  /// No description provided for @actionVerifyBackup.
  ///
  /// In es, this message translates to:
  /// **'Verificar integridad'**
  String get actionVerifyBackup;

  /// No description provided for @actionSeedPractice.
  ///
  /// In es, this message translates to:
  /// **'Cargar datos de ejemplo'**
  String get actionSeedPractice;

  /// No description provided for @actionResetPractice.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar base de práctica'**
  String get actionResetPractice;

  /// No description provided for @actionConfigurePin.
  ///
  /// In es, this message translates to:
  /// **'Configurar PIN'**
  String get actionConfigurePin;

  /// No description provided for @actionSwitchRole.
  ///
  /// In es, this message translates to:
  /// **'Cambiar rol'**
  String get actionSwitchRole;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
