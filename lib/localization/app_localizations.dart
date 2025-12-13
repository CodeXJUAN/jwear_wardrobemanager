import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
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
/// import 'localization/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'JWEAR'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get login;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @myWardrobe.
  ///
  /// In es, this message translates to:
  /// **'Mi Armario'**
  String get myWardrobe;

  /// No description provided for @addItem.
  ///
  /// In es, this message translates to:
  /// **'Añadir Prenda'**
  String get addItem;

  /// No description provided for @editItem.
  ///
  /// In es, this message translates to:
  /// **'Editar Prenda'**
  String get editItem;

  /// No description provided for @deleteItem.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Prenda'**
  String get deleteItem;

  /// No description provided for @confirmDelete.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar esta prenda?'**
  String get confirmDelete;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// No description provided for @brand.
  ///
  /// In es, this message translates to:
  /// **'Marca'**
  String get brand;

  /// No description provided for @size.
  ///
  /// In es, this message translates to:
  /// **'Talla'**
  String get size;

  /// No description provided for @color.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @price.
  ///
  /// In es, this message translates to:
  /// **'Precio'**
  String get price;

  /// No description provided for @stock.
  ///
  /// In es, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @description.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get description;

  /// No description provided for @scanQR.
  ///
  /// In es, this message translates to:
  /// **'Escanear QR'**
  String get scanQR;

  /// No description provided for @personalInfo.
  ///
  /// In es, this message translates to:
  /// **'Información Personal'**
  String get personalInfo;

  /// No description provided for @myName.
  ///
  /// In es, this message translates to:
  /// **'Juan Manuel López Arrieta'**
  String get myName;

  /// No description provided for @appRating.
  ///
  /// In es, this message translates to:
  /// **'Valoración del desarrollo Android'**
  String get appRating;

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'JWEAR - E-commerce App'**
  String get appName;

  /// No description provided for @appDescription.
  ///
  /// In es, this message translates to:
  /// **'Esta aplicación fue desarrollada como proyecto final. El desarrollo en Flutter ha sido una experiencia muy enriquecedora que me ha permitido aprender sobre gestión de estado, navegación, persistencia de datos y diseño de interfaces móviles.'**
  String get appDescription;

  /// No description provided for @start.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get start;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión'**
  String get logout;

  /// No description provided for @fieldRequired.
  ///
  /// In es, this message translates to:
  /// **'Campo obligatorio'**
  String get fieldRequired;

  /// No description provided for @invalidNumber.
  ///
  /// In es, this message translates to:
  /// **'Número inválido'**
  String get invalidNumber;

  /// No description provided for @imageUrl.
  ///
  /// In es, this message translates to:
  /// **'URL de la imagen'**
  String get imageUrl;

  /// No description provided for @itemUpdated.
  ///
  /// In es, this message translates to:
  /// **'Prenda actualizada'**
  String get itemUpdated;

  /// No description provided for @itemAdded.
  ///
  /// In es, this message translates to:
  /// **'Prenda añadida'**
  String get itemAdded;

  /// No description provided for @itemDeleted.
  ///
  /// In es, this message translates to:
  /// **'Prenda eliminada'**
  String get itemDeleted;

  /// No description provided for @itemNotFound.
  ///
  /// In es, this message translates to:
  /// **'Prenda no encontrada'**
  String get itemNotFound;

  /// No description provided for @confirmDeletion.
  ///
  /// In es, this message translates to:
  /// **'Confirmar eliminación'**
  String get confirmDeletion;

  /// No description provided for @units.
  ///
  /// In es, this message translates to:
  /// **'unidades'**
  String get units;

  /// No description provided for @loginOrRegister.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión o Registrarse'**
  String get loginOrRegister;

  /// No description provided for @register.
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get register;

  /// No description provided for @flipCamera.
  ///
  /// In es, this message translates to:
  /// **'Girar cámara'**
  String get flipCamera;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @catalan.
  ///
  /// In es, this message translates to:
  /// **'Catalán'**
  String get catalan;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get english;

  /// No description provided for @emailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con este correo electrónico.'**
  String get emailInUse;

  /// No description provided for @invalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico o contraseña incorrectos.'**
  String get invalidCredentials;

  /// No description provided for @invalidQrCode.
  ///
  /// In es, this message translates to:
  /// **'Código QR no válido'**
  String get invalidQrCode;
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
      <String>['ca', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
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
