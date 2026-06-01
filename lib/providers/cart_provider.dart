import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  double get tax => subtotal * 0.08;
  double get shipping => _items.isEmpty ? 0 : 25;
  double get total => subtotal + tax + shipping;

  int get count => _items.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }

    notifyListeners();
  }

  void increase(Product product) {
    final item = _items.firstWhere((i) => i.product.id == product.id);
    item.quantity++;
    notifyListeners();
  }

  void decrease(Product product) {
    final item = _items.firstWhere((i) => i.product.id == product.id);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
