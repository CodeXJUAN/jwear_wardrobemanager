import 'package:flutter/material.dart';
import '../models/prenda_model.dart';

class DataProvider with ChangeNotifier {
  static final DataProvider _instance = DataProvider._internal();

  factory DataProvider() {
    return _instance;
  }

  DataProvider._internal();

  final List<Prenda> _items = [];

  bool _isUserLogged = false;

  List<Prenda> get items => _items;

  void addPrenda(Prenda p) {
    _items.add(p);
    notifyListeners();
  }

  void removePrenda(String id) {
    _items.removeWhere((prenda) => prenda.id == id);
    notifyListeners();
  }

  void updatePrenda(String id, Prenda nueva) {
    final index = _items.indexWhere((prenda) => prenda.id == id);
    if (index != -1) {
      _items[index] = nueva;
      notifyListeners();
    }
  }

  bool isUserLogged() {
    return _isUserLogged;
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

