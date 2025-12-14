import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:treballfinalflutter/models/prenda_model.dart';
import 'package:treballfinalflutter/models/user_model.dart';
import 'package:uuid/uuid.dart';

/// Provider para la gestión de datos de la aplicación.
///
/// Se encarga de leer y escribir los datos de prendas y usuarios
/// en un archivo JSON local (db.json).
class DataProvider with ChangeNotifier {
  List<Prenda> _items = []; // Lista de prendas en memoria.
  List<User> _users = []; // Lista de usuarios en memoria.
  File? _jsonFile; // Archivo JSON que actúa como base de datos.
  bool _initialized = false; // Flag para controlar la inicialización.

  /// Devuelve la lista de prendas.
  List<Prenda> get items => _items;

  /// Constructor. Inicia el proceso de inicialización.
  DataProvider() {
    _init();
  }

  /// Inicializa el provider, creando el archivo db.json si no existe.
  Future<void> _init() async {
    if (_initialized) return;
    final directory = await getApplicationDocumentsDirectory();
    _jsonFile = File('${directory.path}/db.json');
    if (!await _jsonFile!.exists()) {
      await _jsonFile!.create();
      await _jsonFile!.writeAsString(jsonEncode({'prendas': [], 'users': []}));
    }
    _initialized = true;
    await _readData(); // Lee los datos iniciales del archivo.
  }

  /// Lee los datos del archivo JSON y los carga en memoria.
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
      // Si hay un error, se inicializan las listas como vacías.
      _items = [];
      _users = [];
    }
    notifyListeners();
  }

  /// Escribe los datos actuales de memoria al archivo JSON.
  Future<void> _writeData() async {
    if (_jsonFile == null) return;
    final data = {
      'prendas': _items.map((item) => item.toMap()).toList(),
      'users': _users.map((user) => user.toMap()).toList(),
    };
    await _jsonFile!.writeAsString(jsonEncode(data));
  }

  /// Añade una nueva prenda a la lista.
  Future<void> addPrenda(Prenda prenda) async {
    prenda.id = const Uuid().v4(); // Genera un ID único.
    _items.add(prenda);
    await _writeData();
    notifyListeners();
  }

  /// Actualiza una prenda existente por su ID.
  Future<void> updatePrenda(String id, Prenda prenda) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = prenda;
      await _writeData();
      notifyListeners();
    }
  }

  /// Elimina una prenda de la lista por su ID.
  Future<void> removePrenda(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _writeData();
    notifyListeners();
  }

  // --- Gestión de usuarios ---

  /// Busca un usuario por email y contraseña.
  Future<User?> getUserByEmailAndPassword(String email, String password) async {
    await _readData(); // Asegura que los datos están actualizados.
    try {
      return _users.firstWhere(
          (user) => user.email == email && user.password == password);
    } catch (e) {
      return null; // Devuelve null si no se encuentra.
    }
  }

  /// Comprueba si ya existe un usuario con un email determinado.
  Future<bool> userExists(String email) async {
    await _readData();
    return _users.any((user) => user.email == email);
  }

  /// Añade un nuevo usuario.
  Future<User> addUser(String email, String password) async {
    final newUser = User(
      id: const Uuid().v4(),
      email: email,
      password: password,
    );
    _users.add(newUser);
    await _writeData();
    notifyListeners();
    return newUser;
  }
}



