import 'package:flutter/material.dart';
import 'package:app/models/course.dart';


class CartProvider extends ChangeNotifier {
  final List<Course> _cartItems = [];

  List<Course> get cartItems => _cartItems;

  void addToCart(Course course) {
    _cartItems.add(course);
    notifyListeners();
  }

  void removeFromCart(Course course) {
    _cartItems.remove(course);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

double get totalPrice => _cartItems.fold(0.0, (sum, item) {
  final cleanPrice = item.price.replaceAll(RegExp(r'[^0-9.]'), '');
  return sum + double.parse(cleanPrice);
});
}