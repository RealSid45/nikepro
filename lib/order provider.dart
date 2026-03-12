import 'package:flutter/material.dart';

class OrderProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _orders = [];

  List<Map<String, dynamic>> get orders => _orders;

  void addOrder(Map<String, dynamic> orderData) {
    _orders.insert(0, orderData);
    notifyListeners();
    print('Order added: ${orderData['orderNumber']}'); // Debug print
  }

  bool get hasOrders => _orders.isNotEmpty;

  int get orderCount => _orders.length;
}