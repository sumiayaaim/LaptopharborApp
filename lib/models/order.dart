import 'cart_item.dart';

class OrderModel {
  final String id;
  final List<CartItem> items;
  final double total;
  final String status;
  final DateTime date;
  final String shippingAddress;

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.date,
    required this.shippingAddress,
  });
}
