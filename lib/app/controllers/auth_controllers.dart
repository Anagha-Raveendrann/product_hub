import 'package:get/get.dart';
import 'package:product_hub/app/services/auth_services.dart';
import '../routes/app_routes.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  var isLoading = false.obs;
  var user = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    try {
      final token = await _authService.getToken();
      if (token != null) {
        user.value = await _authService.getCurrentUser();
        if (user.value != null) {
          Get.offAllNamed(AppRoutes.dashboard);
        }
      }
    } catch (e) {
      // Handle error, perhaps show snackbar or log
      print('Error checking login status: $e');
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final success = await _authService.login(email, password);
      isLoading.value = false;

      if (success) {
        user.value = await _authService.getCurrentUser();
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        Get.snackbar('Error', 'Login failed');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Network error: $e');
    }
  }

  Future<void> register(String name, String email, String password, String role) async {
    isLoading.value = true;
    try {
      final success = await _authService.register(name, email, password, role);
      isLoading.value = false;

      if (success) {
        Get.snackbar('Success', 'Registration successful');
        Get.toNamed(AppRoutes.login);
      } else {
        Get.snackbar('Error', 'Registration failed');
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Network error: $e');
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    user.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}