import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../widgets/app_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final address = TextEditingController();
  final phone = TextEditingController();

  void placeOrder() {
    if (address.text.isEmpty || phone.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter address and phone number')),
      );
      return;
    }

    final cart = context.read<CartProvider>();

    context.read<OrderProvider>().placeOrder(
          items: cart.items,
          total: cart.total,
          address: address.text,
        );

    cart.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Order Confirmed'),
        content: const Text(
          'Your order has been placed successfully. Confirmation email has been generated in app simulation.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(context, '/orders', (route) => false);
            },
            child: const Text('View Orders'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: address,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Shipping Address',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Contact Number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              title: const Text('Total Amount'),
              trailing: Text(
                '\$${cart.total.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
              ),
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Place Order',
            icon: Icons.check_circle_outline,
            onPressed: placeOrder,
          ),
        ],
      ),
    );
  }
}
