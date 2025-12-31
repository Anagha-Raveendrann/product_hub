import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final Product product = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.imageUrl != null)
              Image.network(product.imageUrl!),
            SizedBox(height: 16),
            Text('Name: ${product.name}', style: TextStyle(fontSize: 18)),
            Text('Price: \$${product.price}', style: TextStyle(fontSize: 18)),
            Text('Category: ${product.category}', style: TextStyle(fontSize: 18)),
            Text('Created At: ${product.createdAt}', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}