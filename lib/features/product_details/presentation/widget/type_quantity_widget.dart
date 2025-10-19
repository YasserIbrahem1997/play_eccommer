import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/controller/product_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TypeQuantityWidget extends StatelessWidget {
  const TypeQuantityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final productId = Get.arguments?['product']?.id ?? 'default';
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
      decoration: Ui.getBoxDecoration(
        color: ColorResources.white,
        radius: 30,
        showBoxShadow: true,
      ),
      // i use tag because i open duplicate product details
      // and i want use new controller with every product details opened
      // so should write tag with every GetBuilder without tag i will show error
      child: GetBuilder<ProductDetailsController>(
        tag: productId.toString(),
        builder: (controller) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.typeQuantity = Labels.quarterKilo.tr;
                  controller.update();
                  controller.jobDebounce.add(controller.typeQuantity);
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
                  decoration: Ui.getBoxDecoration(
                    color: controller.typeQuantity == Labels.quarterKilo.tr
                        ? ColorResources.primary
                        : ColorResources.white,
                    radius: 30,
                  ),
                  child: Center(
                    child: controller.typeQuantity == Labels.quarterKilo.tr
                        ? TextWidget.textColorWhiteFontBold(
                            Labels.quarterKilo.tr,
                            size: SizeText.medium)
                        : TextWidget.textColorBlackFontBold(
                            Labels.quarterKilo.tr,
                            size: SizeText.medium),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.typeQuantity = Labels.halfKilo.tr;
                  controller.update();
                  controller.jobDebounce.add(controller.typeQuantity);
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
                  decoration: Ui.getBoxDecoration(
                    color: controller.typeQuantity == Labels.halfKilo.tr
                        ? ColorResources.primary
                        : ColorResources.white,
                    radius: 30,
                  ),
                  child: Center(
                    child: controller.typeQuantity == Labels.halfKilo.tr
                        ? TextWidget.textColorWhiteFontBold(Labels.halfKilo.tr,
                            size: SizeText.medium)
                        : TextWidget.textColorBlackFontBold(Labels.halfKilo.tr,
                            size: SizeText.medium),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.typeQuantity = Labels.kilo.tr;
                  controller.update();
                  controller.jobDebounce.add(controller.typeQuantity);
                },
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
                  decoration: Ui.getBoxDecoration(
                    color: controller.typeQuantity == Labels.kilo.tr
                        ? ColorResources.primary
                        : ColorResources.white,
                    radius: 30,
                  ),
                  child: Center(
                    child: controller.typeQuantity == Labels.kilo.tr
                        ? TextWidget.textColorWhiteFontBold(Labels.kilo.tr,
                            size: SizeText.medium)
                        : TextWidget.textColorBlackFontBold(Labels.kilo.tr,
                            size: SizeText.medium),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
