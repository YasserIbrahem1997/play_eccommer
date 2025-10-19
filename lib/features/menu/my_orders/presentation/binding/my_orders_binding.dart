import 'package:e_commerce_with_odoo/features/menu/my_orders/presentation/controller/my_orders_controller.dart';
import 'package:get/get.dart';

class MyOrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyOrdersController>(() => MyOrdersController());
  }
}
