import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import 'package:treballfinalflutter/providers/data_provider.dart';
import 'package:treballfinalflutter/providers/locale_provider.dart';
import 'package:treballfinalflutter/screens/splash_screen.dart';
import 'package:treballfinalflutter/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DataProvider()),
        ChangeNotifierProxyProvider<DataProvider, AuthProvider>(
          create: (context) => AuthProvider(context.read<DataProvider>()),
          update: (context, dataProvider, authProvider) {
            authProvider!.setDataProvider(dataProvider);
            return authProvider;
          },
        ),
        ChangeNotifierProvider(
            create: (context) => LocaleProvider(const Locale('es'))),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, child) {
          return MaterialApp(
            title: 'JWEAR',
            theme: ThemeData.dark(),
            locale: localeProvider.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const SplashScreen(),
            routes: {
              '/login': (context) => const LoginScreen(),
            },
          );
        },
      ),
    );
  }
}