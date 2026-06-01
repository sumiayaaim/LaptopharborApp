import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => _orders;

  void placeOrder({
    required List<CartItem> items,
    required double total,
    required String address,
  }) {
    _orders.insert(
      0,
      OrderModel(
        id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
        items: items.map((e) => CartItem(product: e.product, quantity: e.quantity)).toList(),
        total: total,
        status: 'Processing',
        date: DateTime.now(),
        shippingAddress: address,
      ),
    );

    notifyListeners();
  }
}
