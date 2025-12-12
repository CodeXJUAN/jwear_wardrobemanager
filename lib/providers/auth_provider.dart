import 'package:flutter/material.dart';
import 'package:treballfinalflutter/models/user_model.dart';
import 'package:treballfinalflutter/providers/data_provider.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  DataProvider? _dataProvider;

  User? get user => _user;

  AuthProvider(this._dataProvider);

  void setDataProvider(DataProvider dataProvider) {
    _dataProvider = dataProvider;
  }

  bool get isUserLogged => _user != null;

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

  Future<void> signUpWithEmail(String email, String password) async {
    if (_dataProvider == null) throw Exception("DataProvider not initialized");

    if (await _dataProvider!.userExists(email)) {
      throw Exception('emailInUse');
    }

    final newUser = await _dataProvider!.addUser(email, password);
    _user = newUser; // auto-login after registration
    notifyListeners();
  }

  Future<void> signOut() async {
    _user = null;
    notifyListeners();
  }
}
