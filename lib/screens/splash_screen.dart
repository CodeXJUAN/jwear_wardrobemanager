import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import 'package:treballfinalflutter/screens/home_screen.dart';
import 'package:treballfinalflutter/screens/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        if (auth.isUserLogged) {
          return const HomeScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
