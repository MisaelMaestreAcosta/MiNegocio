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
