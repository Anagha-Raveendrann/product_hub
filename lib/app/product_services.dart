import 'dart:convert';

import 'package:product_hub/app/models/product_model.dart';
import 'package:product_hub/app/services/api_services.dart';

class ProductService {
  final ApiService _apiService = ApiService();

  Future<List<Product>> getProducts({
    int page = 1,
    int limit = 10,
    String? search,
    String? category,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'limit': limit.toString(),
      if (search != null) 'search': search,
      if (category != null) 'category': category,
    };

    final uri = Uri.parse('${ApiService.baseUrl}/products').replace(queryParameters: queryParams);
    final response = await _apiService.get('${uri.path}?${uri.query}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final products = data['data']['products'] as List;
      return products.map((json) => Product.fromJson(json)).toList();
    }
    return [];
  }

  Future<Product?> getProduct(String id) async {
    final response = await _apiService.get('/products/$id');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Product.fromJson(data['data']);
    }
    return null;
  }

  Future<bool> createProduct(String name, double price, String category) async {
    final response = await _apiService.post('/products', {
      'name': name,
      'price': price,
      'category': category,
    });
    return response.statusCode == 201;
  }

  Future<bool> updateProduct(String id, String name, double price, String category) async {
    final response = await _apiService.put('/products/$id', {
      'name': name,
      'price': price,
      'category': category,
    });
    return response.statusCode == 200;
  }

  Future<bool> deleteProduct(String id) async {
    final response = await _apiService.delete('/products/$id');
    return response.statusCode == 204;
  }

  Future<String?> uploadImage(String id, String filePath) async {
    final response = await _apiService.uploadImage('/products/$id/image', filePath);
    if (response.statusCode == 200) {
      final data = jsonDecode(await response.stream.bytesToString());
      return data['imageUrl'];
    }
    return null;
  }
}