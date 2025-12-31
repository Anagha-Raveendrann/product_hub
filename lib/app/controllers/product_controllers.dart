import 'package:get/get.dart';
import 'package:product_hub/app/product_services.dart';
import '../models/product_model.dart';


class ProductController extends GetxController {
  final ProductService _productService = ProductService();

  var products = <Product>[].obs;
  var isLoading = false.obs;
  var currentPage = 1.obs;
  var totalPages = 1.obs;
  var searchQuery = ''.obs;
  var selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts({bool refresh = false}) async {
    try {
      if (refresh) currentPage.value = 1;
      isLoading.value = true;
      final fetchedProducts = await _productService.getProducts(
        page: currentPage.value,
        search: searchQuery.value.isNotEmpty ? searchQuery.value : null,
        category: selectedCategory.value.isNotEmpty ? selectedCategory.value : null,
      );
      if (refresh) {
        products.assignAll(fetchedProducts);
      } else {
        products.addAll(fetchedProducts);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch products: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createProduct(String name, double price, String category) async {
    try {
      final success = await _productService.createProduct(name, price, category);
      if (success) {
        fetchProducts(refresh: true);
        Get.back();
      } else {
        Get.snackbar('Error', 'Failed to create product');
      }
    } catch (e) {
      Get.snackbar('Error', 'Network error: $e');
    }
  }

  Future<void> updateProduct(String id, String name, double price, String category) async {
    try {
      final success = await _productService.updateProduct(id, name, price, category);
      if (success) {
        fetchProducts(refresh: true);
        Get.back();
      } else {
        Get.snackbar('Error', 'Failed to update product');
      }
    } catch (e) {
      Get.snackbar('Error', 'Network error: $e');
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      final success = await _productService.deleteProduct(id);
      if (success) {
        products.removeWhere((product) => product.id == id);
      } else {
        Get.snackbar('Error', 'Failed to delete product');
      }
    } catch (e) {
      Get.snackbar('Error', 'Network error: $e');
    }
  }

  Future<String?> uploadImage(String id, String filePath) async {
    return await _productService.uploadImage(id, filePath);
  }

  void search(String query) {
    searchQuery.value = query;
    fetchProducts(refresh: true);
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    fetchProducts(refresh: true);
  }

  void loadMore() {
    if (currentPage.value < totalPages.value) {
      currentPage.value++;
      fetchProducts();
    }
  }
}