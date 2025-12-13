import 'package:flutter/material.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale;

  LocaleProvider(this._locale);

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (!supportedLocales.contains(locale)) return;

    _locale = locale;
    notifyListeners();
  }

  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('ca'),
    Locale('en'),
  ];
}
