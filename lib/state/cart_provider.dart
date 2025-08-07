import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final double price;
  int quantity;

  CartItem({required this.name, required this.price, this.quantity = 1});
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(String name, double price) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index != -1) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(name: name, price: price));
    }
    notifyListeners();
  }

  void increaseQuantity(String name) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index != -1) {
      _items[index].quantity += 1;
      notifyListeners();
    }
  }

  void decreaseQuantity(String name) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index != -1 && _items[index].quantity > 0) {
      _items[index].quantity -= 1;
      // Do not remove item if quantity is 0
      notifyListeners();
    }
  }

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.price * item.quantity);
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void removeItem(String name) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index != -1) {
      _items.removeAt(index);
      notifyListeners();
    }
  }
}
