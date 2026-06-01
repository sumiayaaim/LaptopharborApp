import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/order_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrderProvider>().orders;

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (_, index) {
                final order = orders[index];

                return Card(
                  child: ExpansionTile(
                    title: Text(order.id),
                    subtitle: Text(DateFormat('dd MMM yyyy, hh:mm a').format(order.date)),
                    trailing: Chip(
                      label: Text(order.status),
                      backgroundColor: Colors.orange.shade100,
                    ),
                    children: [
                      ...order.items.map(
                        (item) => ListTile(
                          title: Text(item.product.name),
                          subtitle: Text('Qty: ${item.quantity}'),
                          trailing: Text('\$${item.product.price}'),
                        ),
                      ),
                      ListTile(
                        title: const Text('Shipping Address'),
                        subtitle: Text(order.shippingAddress),
                      ),
                      ListTile(
                        title: const Text('Tracking'),
                        subtitle: const Text('Warehouse → Dispatched → In Transit → Delivered'),
                      ),
                      ListTile(
                        title: const Text('Total'),
                        trailing: Text(
                          '\$${order.total.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
