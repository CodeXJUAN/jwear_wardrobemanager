import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:treballfinalflutter/models/prenda_model.dart';

class DataProvider with ChangeNotifier {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  List<Prenda> _items = [];
  User? _user;

  List<Prenda> get items => _items;

  void updateUser(User? user) {
    _user = user;
    if (_user != null) {
      _listenToData();
    } else {
      _items = [];
      notifyListeners();
    }
  }

  void _listenToData() {
    _database.child('prendas').onValue.listen((event) {
      if (event.snapshot.value != null) {
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        _items = data.entries.map((e) {
          final prenda = Map<String, dynamic>.from(e.value as Map);
          return Prenda.fromMap(prenda, e.key);
        }).toList();
      } else {
        _items = [];
      }
      notifyListeners();
    });
  }

  Future<void> addPrenda(Prenda prenda) async {
    try {
      final newPrendaRef = _database.child('prendas').push();
      await newPrendaRef.set(prenda.toMap());
    } catch (e) {
      print(e);
    }
  }

  Future<void> updatePrenda(String id, Prenda prenda) async {
    try {
      await _database.child('prendas').child(id).update(prenda.toMap());
    } catch (e) {
      print(e);
    }
  }

  Future<void> removePrenda(String id) async {
    try {
      await _database.child('prendas').child(id).remove();
    } catch (e) {
      print(e);
    }
  }
}


