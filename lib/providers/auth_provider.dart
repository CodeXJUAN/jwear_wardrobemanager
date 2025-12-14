import 'package:flutter/material.dart';
import 'package:treballfinalflutter/models/user_model.dart';
import 'package:treballfinalflutter/providers/data_provider.dart';

/// Provider para gestionar la autenticación del usuario.
///
/// Se encarga del inicio de sesión, registro y cierre de sesión.
class AuthProvider extends ChangeNotifier {
  User? _user; // Usuario actualmente autenticado.
  DataProvider? _dataProvider; // Provider de datos para acceder a los usuarios.

  /// Devuelve el usuario actual, o null si no hay nadie autenticado.
  User? get user => _user;

  /// Constructor que recibe una instancia de [DataProvider].
  AuthProvider(this._dataProvider);

  /// Método para establecer o actualizar la instancia de [DataProvider].
  void setDataProvider(DataProvider dataProvider) {
    _dataProvider = dataProvider;
  }

  /// Devuelve `true` si hay un usuario autenticado.
  bool get isUserLogged => _user != null;

  /// Inicia sesión con email y contraseña.
  ///
  /// Lanza una excepción si las credenciales son incorrectas.
  Future<void> signInWithEmail(String email, String password) async {
    if (_dataProvider == null) throw Exception("DataProvider not initialized");

    final user =
        await _dataProvider!.getUserByEmailAndPassword(email, password);
    if (user != null) {
      _user = user;
      notifyListeners();
    } else {
      throw Exception('invalidCredentials');
    }
  }

  /// Registra un nuevo usuario con email y contraseña.
  ///
  /// Lanza una excepción si el email ya está en uso.
  Future<void> signUpWithEmail(String email, String password) async {
    if (_dataProvider == null) throw Exception("DataProvider not initialized");

    if (await _dataProvider!.userExists(email)) {
      throw Exception('emailInUse');
    }

    final newUser = await _dataProvider!.addUser(email, password);
    _user = newUser; // Inicia sesión automáticamente tras el registro.
    notifyListeners();
  }

  /// Cierra la sesión del usuario actual.
  Future<void> signOut() async {
    _user = null;
    notifyListeners();
  }
}
