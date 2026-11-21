import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_second_app/models/product.dart';
import 'package:my_second_app/pages/product_details_page.dart';
import 'package:my_second_app/pages/settings_page.dart';
import 'package:my_second_app/widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('home.title')),
        actions: [
          IconButton(
            tooltip: context.tr('settings.title'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SettingsPage(onThemeChanged: onThemeChanged),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProductDetailsPage(product: product),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}