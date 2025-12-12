import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:treballfinalflutter/models/prenda_model.dart';
import 'package:treballfinalflutter/models/user_model.dart';
import 'package:uuid/uuid.dart';

class DataProvider with ChangeNotifier {
  List<Prenda> _items = [];
  List<User> _users = [];
  File? _jsonFile;
  bool _initialized = false;

  List<Prenda> get items => _items;

  DataProvider() {
    _init();
  }

  Future<void> _init() async {
    if (_initialized) return;
    final directory = await getApplicationDocumentsDirectory();
    _jsonFile = File('${directory.path}/db.json');
    if (!await _jsonFile!.exists()) {
      await _jsonFile!.create();
      await _jsonFile!.writeAsString(jsonEncode({'prendas': [], 'users': []}));
    }
    _initialized = true;
    await _readData();
  }

  Future<void> _readData() async {
    if (!_initialized || _jsonFile == null) return;

    try {
      final content = await _jsonFile!.readAsString();
      if (content.isEmpty) {
        _items = [];
        _users = [];
      } else {
        final data = jsonDecode(content) as Map<String, dynamic>;
        final prendasData = data['prendas'] as List<dynamic>? ?? [];
        _items = prendasData
            .map((item) =>
                Prenda.fromMap(item as Map<String, dynamic>, item['id']))
            .toList();

        final usersData = data['users'] as List<dynamic>? ?? [];
        _users =
            usersData.map((item) => User.fromMap(item as Map<String, dynamic>)).toList();
      }
    } catch (e) {
      _items = [];
      _users = [];
    }
    notifyListeners();
  }

  Future<void> _writeData() async {
    if (_jsonFile == null) return;
    final data = {
      'prendas': _items.map((item) => item.toMap()).toList(),
      'users': _users.map((user) => user.toMap()).toList(),
    };
    await _jsonFile!.writeAsString(jsonEncode(data));
  }

  Future<void> addPrenda(Prenda prenda) async {
    prenda.id = const Uuid().v4();
    _items.add(prenda);
    await _writeData();
    notifyListeners();
  }

  Future<void> updatePrenda(String id, Prenda prenda) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = prenda;
      await _writeData();
      notifyListeners();
    }
  }

  Future<void> removePrenda(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _writeData();
    notifyListeners();
  }

  // User management
  Future<User?> getUserByEmailAndPassword(String email, String password) async {
    await _readData();
    try {
      return _users.firstWhere(
          (user) => user.email == email && user.password == password);
    } catch (e) {
      return null;
    }
  }

  Future<bool> userExists(String email) async {
    await _readData();
    return _users.any((user) => user.email == email);
  }

  Future<User> addUser(String email, String password) async {
    final newUser = User(
      id: const Uuid().v4(),
      email: email,
      password: password, // En una aplicación real, esto debería estar hasheado
    );
    _users.add(newUser);
    await _writeData();
    notifyListeners();
    return newUser;
  }
}



