import 'package:get/get.dart';

import '../controller/product_details_controller.dart';

class ProductDetailsBinding extends Bindings {
  @override
  void dependencies() {
    // i use tag because i open duplicate product details
    // and i want use new controller with every product details opened
    final productId = Get.arguments?['product']?.id ?? 'default';

    Get.lazyPut<ProductDetailsController>(
      () => ProductDetailsController(),
      tag: productId.toString(),
    );
  }
}
