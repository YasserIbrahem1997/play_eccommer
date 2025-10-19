import 'package:e_commerce_with_odoo/features/confirm_order/presentation/controller/confirm_order_controller.dart';
import 'package:get/get.dart';

class ConfirmOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfirmOrderController>(
      () => ConfirmOrderController(),
    );
  }
}
