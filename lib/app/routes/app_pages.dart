import 'package:get/get.dart';
import 'package:product_hub/app/views/add_edit_product.dart';
import 'package:product_hub/app/views/dashbord_views.dart';
import 'package:product_hub/app/views/product_view_model.dart';
import '../bindings/product_binding.dart';
import '../bindings/auth_bindings.dart';
import '../views/login_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => ProductDetailView(),
    ),
    GetPage(
      name: AppRoutes.addProduct,
      page: () => AddEditProductView(isEdit: false),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.editProduct,
      page: () => AddEditProductView(isEdit: true),
      binding: ProductBinding(),
    ),
  ];
}