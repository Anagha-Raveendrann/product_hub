import 'package:get/get.dart';
import 'package:product_hub/app/controllers/auth_controllers.dart';


class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}