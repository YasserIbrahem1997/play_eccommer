import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/res/images.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/menu/language/presentation/widget/language_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/language_controller.dart';

class LanguageView extends GetView<LanguageController> {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.language.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: Container(
        padding: EdgeInsets.only(top: 12.r),
        child: GetBuilder<LanguageController>(
          builder: (controller) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.r, vertical: 22.r),
            child: Column(
              children: [
                InkWell(
                    onTap: () {
                      controller.changeLan(true);
                    },
                    child: languageItemWidget(Images.usa, Labels.english)),
                SizedBox(height: 12.h),
                InkWell(
                    onTap: () {
                      controller.changeLan(false);
                    },
                    child: languageItemWidget(Images.ksa, Labels.arabic)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
