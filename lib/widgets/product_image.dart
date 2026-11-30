import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.product,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  final Product product;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Image.asset(
      product.imagePath,
      fit: fit,
      alignment: alignment,
      cacheWidth: 800,
      semanticLabel: product.name,
      errorBuilder: (_, _, _) => Container(
        color: scheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: Icon(Icons.image_not_supported, color: scheme.onSurfaceVariant),
      ),
    );
  }
}
