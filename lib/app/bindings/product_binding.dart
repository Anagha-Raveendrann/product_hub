import 'package:get/get.dart';
import 'package:product_hub/app/controllers/product_controllers.dart';


class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
  }
}