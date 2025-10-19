import 'package:e_commerce_with_odoo/features/search_product/presentation/controller/search_product_controller.dart';
import 'package:get/get.dart';


class SearchProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchProductController>(
      () => SearchProductController(),
    );
  }
}
