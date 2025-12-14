import 'package:flutter/material.dart';

/// Provider para gestionar el idioma (locale) de la aplicación.
class LocaleProvider extends ChangeNotifier {
  Locale _locale; // El idioma actual de la aplicación.

  /// Constructor que inicializa el provider con un idioma.
  LocaleProvider(this._locale);

  /// Devuelve el idioma actual.
  Locale get locale => _locale;

  /// Establece un nuevo idioma para la aplicación.
  ///
  /// Solo cambia el idioma si está en la lista de idiomas soportados.
  void setLocale(Locale locale) {
    if (!supportedLocales.contains(locale)) return;

    _locale = locale;
    notifyListeners(); // Notifica a los listeners para que la UI se reconstruya.
  }

  /// Lista de idiomas soportados por la aplicación.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'), // Español
    Locale('ca'), // Catalán
    Locale('en'), // Inglés
  ];
}
