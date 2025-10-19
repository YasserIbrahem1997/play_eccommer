import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/controller/product_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddToCartWidget extends HookWidget {
  const AddToCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final count = useState(1);
    final productId = useMemoized(
      () => Get.arguments?['product']?.id ?? 'default',
    );

    return Container(
      height: 60.h,
      color: ColorResources.white,
      padding: EdgeInsets.symmetric(horizontal: 15.r),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            // i use tag because i open duplicate product details
            // and i want use new controller with every product details opened
            // so should write tag with every GetBuilder without tag i will show error
            child: GetBuilder<ProductDetailsController>(
              tag: productId.toString(),
              builder:
                  (controller) =>
                      controller.saveLoading
                          ? Loading()
                          : ButtonWidget(
                            width: 1.sw,
                            colorBtn: ColorResources.primary,
                            text: Text(
                              Labels.addToCart.tr,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: ColorResources.white,
                              ),
                            ),
                            onPressed: () {
                              controller.saveProductDetails(count.value);
                            },
                            marginHorizontal: 5,
                            paddingVertical: 5,
                            radius: 5,
                          ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    child: Icon(
                      Icons.add_circle,
                      size: 30.r,
                      color: ColorResources.primary,
                    ),
                    onTap: () => count.value++,
                  ),
                ),
                Expanded(
                  child: Text(
                    textAlign: TextAlign.center,
                    count.value.toString(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorResources.text,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    child: Icon(
                      Icons.remove_circle,
                      size: 30.r,
                      color: ColorResources.grey,
                    ),
                    onTap: () => count.value > 1 ? count.value-- : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
