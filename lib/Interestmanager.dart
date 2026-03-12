import 'package:flutter/material.dart';

class InterestsManager extends ChangeNotifier {
  static final InterestsManager _instance = InterestsManager._internal();
  factory InterestsManager() => _instance;
  InterestsManager._internal();

  final Map<String, String> _selectedSportsWithImages = {
    'Football': 'assets/images/NT1.jpg',
    'Lifestyle': 'assets/images/NT2.jpg',
    'Running': 'assets/images/NT3.jpg',
  };

  final Map<String, String> _selectedProductsWithImages = {};
  final Map<String, String> _selectedCitiesWithImages = {};

  Map<String, String> get selectedSportsWithImages => Map.unmodifiable(_selectedSportsWithImages);
  Map<String, String> get selectedProductsWithImages => Map.unmodifiable(_selectedProductsWithImages);
  Map<String, String> get selectedCitiesWithImages => Map.unmodifiable(_selectedCitiesWithImages);

  List<String> getDisplayImages() {
    List<String> allImages = [
      ..._selectedSportsWithImages.values,
      ..._selectedProductsWithImages.values,
      ..._selectedCitiesWithImages.values,
    ];
    return allImages.take(3).toList();
  }

  void toggleSport(String name, String image) {
    if (_selectedSportsWithImages.containsKey(name)) {
      _selectedSportsWithImages.remove(name);
    } else {
      _selectedSportsWithImages[name] = image;
    }
    notifyListeners();
  }

  void toggleProduct(String name, String image) {
    if (_selectedProductsWithImages.containsKey(name)) {
      _selectedProductsWithImages.remove(name);
    } else {
      _selectedProductsWithImages[name] = image;
    }
    notifyListeners();
  }

  void toggleCity(String name, String image) {
    if (_selectedCitiesWithImages.containsKey(name)) {
      _selectedCitiesWithImages.remove(name);
    } else {
      _selectedCitiesWithImages[name] = image;
    }
    notifyListeners();
  }

  bool isSportSelected(String name) => _selectedSportsWithImages.containsKey(name);
  bool isProductSelected(String name) => _selectedProductsWithImages.containsKey(name);
  bool isCitySelected(String name) => _selectedCitiesWithImages.containsKey(name);
}


