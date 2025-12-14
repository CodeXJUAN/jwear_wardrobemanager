import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import 'package:treballfinalflutter/screens/home_screen.dart';
import 'package:treballfinalflutter/screens/login_screen.dart';

/// Pantalla de bienvenida (splash screen) que se muestra al iniciar la aplicación.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  /// Comprueba el estado de autenticación y navega a la pantalla correspondiente.
  Future<void> _checkAuthAndNavigate() async {
    // Simula un tiempo de carga para mostrar la splash screen.
    await Future.delayed(const Duration(seconds: 3));

    // Comprueba si el widget sigue montado antes de navegar.
    if (!mounted) return;

    final auth = Provider.of<AuthProvider>(context, listen: false);

    // Navega a HomeScreen si el usuario está logueado, sino a LoginScreen.
    if (auth.isUserLogged) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/jwear_logo_white.png', height: 80),
            const SizedBox(height: 20),
            const Text(
              'JWEAR',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

