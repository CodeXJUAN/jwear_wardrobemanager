import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/firebase_options.dart';
import 'package:treballfinalflutter/providers/data_provider.dart';
import 'package:treballfinalflutter/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, DataProvider>(
          create: (context) => DataProvider(),
          update: (context, auth, previousDataProvider) =>
              previousDataProvider!..updateUser(auth.user),
        ),
      ],
      child: MaterialApp(
        title: 'JWEAR',
        theme: ThemeData.dark(),
        home: const SplashScreen(),
      ),
    );
  }
}