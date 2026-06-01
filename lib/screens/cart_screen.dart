import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/app_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(16),
              child: AppButton(
                text: 'Proceed to Checkout',
                icon: Icons.payment,
                onPressed: () => Navigator.pushNamed(context, '/checkout'),
              ),
            ),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...cart.items.map(
                  (item) => Card(
                    child: ListTile(
                      leading: Image.network(item.product.imageUrl, width: 60, fit: BoxFit.cover),
                      title: Text(item.product.name),
                      subtitle: Text('\$${item.product.price}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => cart.decrease(item.product),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('${item.quantity}'),
                          IconButton(
                            onPressed: () => cart.increase(item.product),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        row('Subtotal', cart.subtotal),
                        row('Tax', cart.tax),
                        row('Shipping', cart.shipping),
                        const Divider(),
                        row('Total', cart.total, bold: true),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget row(String title, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(title, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w500)),
          const Spacer(),
          Text(
            '\$${value.toStringAsFixed(2)}',
            style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
