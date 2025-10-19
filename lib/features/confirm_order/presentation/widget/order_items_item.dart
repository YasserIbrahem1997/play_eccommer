import 'package:e_commerce_with_odoo/core/global_widgets/my_divider.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/product.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/services/language_service.dart';

class OrderItemsItem extends StatelessWidget {
  const OrderItemsItem({required this.data, super.key});

  final Product data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextWidget.textColorBlack(
                data.quantity.toString(),
                size: SizeText.medium,
              ),
            ),
            Expanded(
              flex: 4,
              child: TextWidget.textColorBlack(
                Get.find<LanguageService>().isEn
                    ? data.nameEn.toString()
                    : data.nameAr.toString(),
                size: SizeText.medium,
              ),
            ),
            Expanded(
              child: TextWidget.textColorBlack(
                '${data.quantity * data.price}',
                size: SizeText.medium,
              ),
            ),
            Expanded(
              child: TextWidget.textColorBlack(
                Get.find<DashboardController>().tax.name.toString(),
                size: SizeText.medium,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        myDivider(),
        SizedBox(height: 5.h),
        Row(
          children: [
            Expanded(child: Container()),
            Expanded(flex: 4, child: Container()),
            Expanded(
              child: TextWidget.textColorBlack(
                Labels.total.tr,
                size: SizeText.medium,
              ),
            ),
            Expanded(
              child: TextWidget.textColorBlack(
                (data.quantity * data.price / 1.15).toStringAsFixed(2),
                size: SizeText.medium,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        myDivider(opacity: 1, color: ColorResources.text),
        SizedBox(height: 10.h),
      ],
    );
  }
}
