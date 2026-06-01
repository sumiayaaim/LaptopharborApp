import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import '../widgets/app_button.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final productProvider = context.watch<ProductProvider>();
    final wished = productProvider.isWishlisted(product.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.brand),
        actions: [
          IconButton(
            onPressed: () => productProvider.toggleWishlist(product.id),
            icon: Icon(wished ? Icons.favorite : Icons.favorite_border),
            color: wished ? Colors.red : null,
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: AppButton(
          text: 'Add to Cart',
          icon: Icons.shopping_bag_outlined,
          onPressed: () {
            context.read<CartProvider>().addToCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Product added to cart')),
            );
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: product.id,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.network(
                product.imageUrl,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            product.name,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
          ),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              Text('${product.rating} Ratings'),
              const Spacer(),
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: Color(0xff2B59FF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(product.description),
          const SizedBox(height: 24),
          const Text('Specifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          ...product.specs.entries.map(
            (e) => Card(
              child: ListTile(
                title: Text(e.key),
                trailing: Text(e.value, style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('User Reviews', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          ...product.reviews.map(
            (r) => Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(r),
                subtitle: const Text('Verified buyer'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
