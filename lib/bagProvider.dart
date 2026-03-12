import 'package:flutter/material.dart';

class BagProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _bagItems = [];

  List<Map<String, dynamic>> get bagItems => _bagItems;

  void addToBag(Map<String, dynamic> product) {
    // Find existing item with same name and size
    int existingIndex = _bagItems.indexWhere((item) =>
    item["name"] == product["name"] && item["size"] == product["size"]);

    if (existingIndex != -1) {
      // Item already exists, add to quantity
      _bagItems[existingIndex]["quantity"] =
          (_bagItems[existingIndex]["quantity"] ?? 1) + (product["quantity"] ?? 1);
    } else {
      // New item, add to bag
      _bagItems.add({
        ...product,
        "quantity": product["quantity"] ?? 1,
      });
    }

    notifyListeners();
  }

  void updateQuantity(Map<String, dynamic> item, int newQuantity) {
    int index = _bagItems.indexWhere((bagItem) =>
    bagItem["name"] == item["name"] && bagItem["size"] == item["size"]);

    if (index != -1) {
      if (newQuantity > 0) {
        _bagItems[index]["quantity"] = newQuantity;
        notifyListeners();
      } else {
        removeFromBag(item);
      }
    }
  }

  void removeFromBag(Map<String, dynamic> item) {
    _bagItems.removeWhere((bagItem) =>
    bagItem["name"] == item["name"] && bagItem["size"] == item["size"]);
    notifyListeners();
  }

  void clearBag() {
    _bagItems.clear();
    notifyListeners();
  }

  bool isInBag(String name, String size) {
    return _bagItems.any((item) =>
    item["name"] == name && item["size"] == size);
  }

  // FIXED: Bug was here - was comparing item["size"] == item["size"] instead of size parameter
  int getItemQuantity(String name, String size) {
    int index = _bagItems.indexWhere((item) =>
    item["name"] == name && item["size"] == size); // Fixed comparison

    if (index != -1) {
      return _bagItems[index]["quantity"] ?? 1;
    }
    return 0;
  }

  // Total number of items (considering quantities)
  int get totalItems {
    return _bagItems.fold(
        0, (sum, item) => sum + (item["quantity"] as int? ?? 1));
  }

  // Total price calculation
  double get totalPrice {
    double total = 0;
    for (var item in _bagItems) {
      String priceStr = item["price"] ?? "₹ 0.00";
      priceStr = priceStr.replaceAll('₹', '').replaceAll(',', '').trim();
      double price = double.tryParse(priceStr) ?? 0;
      int quantity = item["quantity"] ?? 1;
      total += price * quantity;
    }
    return total;
  }

  // Number of unique items (not considering quantities)
  int get uniqueItemCount => _bagItems.length;

  bool get isEmpty => _bagItems.isEmpty;

  bool get isNotEmpty => _bagItems.isNotEmpty;
}