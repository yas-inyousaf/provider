import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cartprovider.dart';

const _products = [
  {"id": "p1", "name": "Flutter T-Shirt", "price": 24.99},
  {"id": "p2", "name": "Flutter Dart Mug", "price": 12.99},
  {"id": "p3", "name": "Widget Store", "price": 9.99},
  {"id": "p4", "name": "Firebase Sticker Pack", "price": 4.99},
  {"id": "p5", "name": "Firebase Sticker Pack", "price": 4.99},
];

class ShopsScreensss extends StatelessWidget {
  const ShopsScreensss({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shop")),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.90,
        ),
        itemCount: _products.length,
        itemBuilder: (BuildContext context, int index) {
          final product = _products[index];
          return ProductCard(
            name: product["name"] as String,
            price: product["price"] as double,
          );
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final double price;

  const ProductCard({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Icon(
                  Icons.inventory_2,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Text(
              _products["name"] as String,
              style: TextStyle(fontWeight: FontWeight.bold),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 3),
            Text(
              "\$${_products["price"]}",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 9),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.read<CartProvider>().addItem(
                  _products["id"] as String,
                  _products["name"] as String,
                  _products["price"] as double,
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 6),
                ),
                child: Text("Add to cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
