import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_hub/app/controllers/auth_controllers.dart';
import 'package:product_hub/app/controllers/product_controllers.dart';
import 'package:product_hub/app/routes/app_routes.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final AuthController authController = Get.find();
  final ProductController productController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: authController.logout,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: productController.search,
                    decoration: InputDecoration(
                      labelText: 'Search',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                DropdownButton<String>(
                  value: productController.selectedCategory.value.isEmpty
                      ? null
                      : productController.selectedCategory.value,
                  hint: Text('Category'),
                  items: ['electronics', 'clothing', 'books'].map((category) => DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  )).toList(),
                  onChanged: (value) => productController.filterByCategory(value ?? ''),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: productController.products.length,
              itemBuilder: (context, index) {
                final product = productController.products[index];
                return ListTile(
                  leading: product.imageUrl != null
                      ? Image.network(product.imageUrl!, width: 50, height: 50)
                      : Icon(Icons.image),
                  title: Text(product.name),
                  subtitle: Text('${product.price} - ${product.category}'),
                  trailing: authController.user.value?.role == 'admin'
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () => Get.toNamed(AppRoutes.editProduct, arguments: product),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () => productController.deleteProduct(product.id),
                            ),
                          ],
                        )
                      : null,
                  onTap: () => Get.toNamed(AppRoutes.productDetail, arguments: product),
                );
              },
            )),
          ),
        ],
      ),
      floatingActionButton: Obx(() => authController.user.value?.role == 'admin'
          ? FloatingActionButton(
              onPressed: () => Get.toNamed(AppRoutes.addProduct),
              child: Icon(Icons.add),
            )
          : SizedBox()),
    );
  }
}