import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_image.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: SizedBox(
                width: double.infinity,
                child: ProductImage(product: product, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: text.headlineSmall),
                  const SizedBox(height: 8),
                  Chip(
                    avatar: const Icon(Icons.category, size: 18),
                    label: Text(product.category),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '₱${product.price.toStringAsFixed(2)}',
                    style: text.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(product.description, style: text.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
