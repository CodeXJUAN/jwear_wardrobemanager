import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prenda_model.dart';

class DataProvider with ChangeNotifier {
  static final DataProvider _instance = DataProvider._internal();
  factory DataProvider() => _instance;
  DataProvider._internal();

  final List<Prenda> _items = [];
  bool _isUserLogged = false;

  List<Prenda> get items => _items;
  bool isUserLogged() => _isUserLogged;

  // Cargar datos al iniciar
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('prendas');
    if (data != null) {
      final List<dynamic> decoded = json.decode(data);
      _items.clear();
      _items.addAll(decoded.map((e) => Prenda.fromMap(e)).toList());
      notifyListeners();
    }
  }

  // Guardar datos
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(_items.map((e) => e.toMap()).toList());
    await prefs.setString('prendas', encoded);
  }

  void addPrenda(Prenda p) {
    _items.add(p);
    _saveData();
    notifyListeners();
  }

  void removePrenda(String id) {
    _items.removeWhere((prenda) => prenda.id == id);
    _saveData();
    notifyListeners();
  }

  void updatePrenda(String id, Prenda nueva) {
    final index = _items.indexWhere((prenda) => prenda.id == id);
    if (index != -1) {
      _items[index] = nueva;
      _saveData();
      notifyListeners();
    }
  }

  void login() {
    _isUserLogged = true;
    notifyListeners();
  }

  void logout() {
    _isUserLogged = false;
    notifyListeners();
  }
}
