import 'package:flutter/material.dart';
import '../model/product.dart';

class ProductView extends StatelessWidget {
  final List<Product> products;

  const ProductView({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];

        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: Image.network(
              product.thumbnail ?? '',
              width: 50,
              fit: BoxFit.cover,
            ),
            title: Text(product.title ?? ''),
            subtitle: Text('\$${product.price}'),
          ),
        );
      },
    );
  }
}
