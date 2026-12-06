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
