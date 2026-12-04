import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün detayı')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            color: Colors.white,
            height: 245,
            padding: const EdgeInsets.all(20),
            child: Image.asset(product.asset, fit: BoxFit.contain),
          ),
          const SizedBox(height: 20),
          Text(product.name, style: Theme.of(context).textTheme.headlineMedium),
          Text(product.tagline),
          const SizedBox(height: 16),
          Text(product.description),
          const SizedBox(height: 16),
          for (final entry in product.specs.entries)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(entry.key),
              subtitle: Text(entry.value),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${product.price} ${product.currency}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, product),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Sepete ekle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

