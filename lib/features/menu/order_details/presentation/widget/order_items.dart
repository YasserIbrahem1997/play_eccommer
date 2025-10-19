import 'package:e_commerce_with_odoo/core/global_widgets/my_divider.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget.textColorBlackFontBold(
          Labels.yourItems.tr,
          size: SizeText.medium,
        ),
        SizedBox(height: 10.h),
        Row(
          children: [
            Expanded(
              child: TextWidget.textColorBlackFontBold(
                Labels.qty.toString(),
                size: SizeText.medium,
              ),
            ),
            Expanded(
              flex: 4,
              child: TextWidget.textColorBlackFontBold(
                Labels.description.toString(),
                size: SizeText.medium,
              ),
            ),
            Expanded(
              child: TextWidget.textColorBlackFontBold(
                Labels.price.toString(),
                size: SizeText.medium,
              ),
            ),
            Expanded(
              child: TextWidget.textColorBlackFontBold(
                Labels.vat.toString(),
                size: SizeText.medium,
              ),
            ),
          ],
        ),
        SizedBox(height: 5.h),
        myDivider(opacity: 1, color: ColorResources.text),
        SizedBox(height: 10.h),
      ],
    );
  }
}
