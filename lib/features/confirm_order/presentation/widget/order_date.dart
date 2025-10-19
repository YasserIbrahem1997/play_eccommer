import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/controller/confirm_order_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderDate extends GetView<ConfirmOrderController> {
  const OrderDate({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget.textColorBlackFontBold(
          Labels.orderReceiptDate.tr,
          size: SizeText.medium,
        ),
        SizedBox(height: 10.h),
        Container(
          padding: EdgeInsets.all(10.r),
          decoration: Ui.getBoxDecoration(
            radius: 10,
            color: ColorResources.paymentDone,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.access_time_sharp,
                color: ColorResources.white,
                size: 20.sp,
              ),
              SizedBox(width: 10.h),
              Expanded(
                child: TextWidget.text(
                  controller.messageCheckDeliveryLocation.toString(),
                  size: SizeText.medium,
                  color: ColorResources.white,
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
