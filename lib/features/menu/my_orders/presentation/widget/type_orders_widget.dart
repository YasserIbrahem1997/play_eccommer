import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/menu/my_orders/presentation/controller/my_orders_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TypeOrdersWidget extends StatelessWidget {
  const TypeOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 10.r),
      decoration: Ui.getBoxDecoration(color: ColorResources.white, radius: 30),
      child: GetBuilder<MyOrdersController>(
        builder:
            (controller) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.typeQuantity = Labels.allOrders.tr;
                      controller.update();
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.r,
                        vertical: 10.r,
                      ),
                      decoration: Ui.getBoxDecoration(
                        color:
                            controller.typeQuantity == Labels.allOrders.tr
                                ? ColorResources.primary
                                : ColorResources.white,
                        radius: 30,
                      ),
                      child: Center(
                        child:
                            controller.typeQuantity == Labels.allOrders.tr
                                ? TextWidget.textColorWhiteFontBold(
                                  Labels.allOrders.tr,
                                  size: SizeText.medium,
                                )
                                : TextWidget.textColorBlackFontBold(
                                  Labels.allOrders.tr,
                                  size: SizeText.medium,
                                ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 5.w),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.typeQuantity = Labels.favouriteOrders.tr;
                      controller.update();
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.r,
                        vertical: 10.r,
                      ),
                      decoration: Ui.getBoxDecoration(
                        color:
                            controller.typeQuantity == Labels.favouriteOrders.tr
                                ? ColorResources.primary
                                : ColorResources.white,
                        radius: 30,
                      ),
                      child: Center(
                        child:
                            controller.typeQuantity == Labels.favouriteOrders.tr
                                ? TextWidget.textColorWhiteFontBold(
                                  Labels.favouriteOrders.tr,
                                  size: SizeText.medium,
                                )
                                : TextWidget.textColorBlackFontBold(
                                  Labels.favouriteOrders.tr,
                                  size: SizeText.medium,
                                ),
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
