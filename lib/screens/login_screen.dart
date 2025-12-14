import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treballfinalflutter/localization/app_localizations.dart';
import 'package:treballfinalflutter/providers/auth_provider.dart';
import 'package:treballfinalflutter/screens/home_screen.dart';

/// Pantalla de inicio de sesión y registro.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  /// Convierte un código de error en un mensaje localizado.
  String _getErrorMessage(String code, AppLocalizations l) {
    switch (code) {
      case 'emailInUse':
        return l.emailInUse;
      case 'invalidCredentials':
        return l.invalidCredentials;
      default:
        return code;
    }
  }

  /// Intenta iniciar sesión con las credenciales introducidas.
  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      try {
        await Provider.of<AuthProvider>(context, listen: false)
            .signInWithEmail(_emailController.text, _passwordController.text);
        if (mounted) {
          // Navega a la pantalla principal si el login es correcto.
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        }
      } on Exception catch (e) {
        final l = AppLocalizations.of(context)!;
        // Muestra un error si las credenciales son incorrectas.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(_getErrorMessage(
                  e.toString().replaceAll('Exception: ', ''), l))),
        );
      }
    }
  }

  /// Intenta registrar un nuevo usuario con las credenciales introducidas.
  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      try {
        await Provider.of<AuthProvider>(context, listen: false)
            .signUpWithEmail(_emailController.text, _passwordController.text);
        if (mounted) {
          // Navega a la pantalla principal si el registro es correcto.
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        }
      } on Exception catch (e) {
        final l = AppLocalizations.of(context)!;
        // Muestra un error si el email ya está en uso.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(_getErrorMessage(
                  e.toString().replaceAll('Exception: ', ''), l))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline, size: 80, color: Colors.white),
                const SizedBox(height: 40),
                Text(
                  l.loginOrRegister,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                // Campo de texto para el email.
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: l.email,
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.email),
                  ),
                  validator: (value) => value!.isEmpty ? l.fieldRequired : null,
                ),
                const SizedBox(height: 20),
                // Campo de texto para la contraseña.
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: l.password,
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                  validator: (value) => value!.isEmpty ? l.fieldRequired : null,
                ),
                const SizedBox(height: 30),
                // Botón de inicio de sesión.
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: Text(l.login, style: const TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(height: 20),
                // Botón de registro.
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child:
                        Text(l.register, style: const TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
