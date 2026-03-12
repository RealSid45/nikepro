import 'package:flutter/material.dart';

class Favourites extends ChangeNotifier {
  final List<Map<String, String>> _favourites = [];

  List<Map<String, String>> get favourites => _favourites;

  void toggleFavourite(Map<String, String> product) {
    final existingIndex = _favourites.indexWhere(
          (item) => item["name"] == product["name"],
    );

    if (existingIndex != -1) {
      _favourites.removeAt(existingIndex);
    } else {
      _favourites.add(product);
    }
    notifyListeners();
  }

  bool isFavourite(Map<String, String> product) {
    return _favourites.any((item) => item["name"] == product["name"]);
  }
}
