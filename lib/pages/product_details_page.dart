import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_second_app/models/product.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(context.tr(product.nameKey))),
      body: ListView(
        children: [
          Image.asset(
            product.imagePath,
            height: 260,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 260,
              child: Center(child: Icon(Icons.local_florist, size: 80)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(product.nameKey),
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  context.tr(
                    'common.price_per_flower',
                    args: ['${product.price}'],
                  ),
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text(
                  context.tr('product.description'),
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(context.tr(product.descriptionKey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
