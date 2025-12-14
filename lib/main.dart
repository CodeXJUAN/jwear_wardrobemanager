import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import 'package:treballfinalflutter/providers/data_provider.dart';
import 'package:treballfinalflutter/providers/locale_provider.dart';
import 'package:treballfinalflutter/screens/splash_screen.dart';
import 'package:treballfinalflutter/screens/login_screen.dart';

/// Punto de entrada principal de la aplicación.
void main() async {
  // Asegura que los bindings de Flutter estén inicializados antes de ejecutar la app.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

/// Widget raíz de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider para proveer los diferentes providers al árbol de widgets.
    return MultiProvider(
      providers: [
        // Provider para la gestión de datos de la aplicación (prendas, usuarios).
        ChangeNotifierProvider(create: (context) => DataProvider()),
        // Provider para la autenticación, dependiente de DataProvider.
        ChangeNotifierProxyProvider<DataProvider, AuthProvider>(
          create: (context) => AuthProvider(context.read<DataProvider>()),
          update: (context, dataProvider, authProvider) {
            authProvider!.setDataProvider(dataProvider);
            return authProvider;
          },
        ),
        // Provider para gestionar el idioma de la aplicación.
        ChangeNotifierProvider(
            create: (context) => LocaleProvider(const Locale('es'))),
      ],
      // Consumer para reconstruir el MaterialApp cuando cambia el idioma.
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, child) {
          return MaterialApp(
            title: 'JWEAR',
            theme: ThemeData.dark(), // Tema oscuro para toda la app.
            locale: localeProvider.locale, // Idioma actual.
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const SplashScreen(), // Pantalla inicial.
            routes: {
              '/login': (context) => const LoginScreen(),
            },
          );
        },
      ),
    );
  }
}
