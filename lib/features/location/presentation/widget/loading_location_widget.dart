import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/global_widgets/loading_widget.dart';
import '../controller/location_controller.dart';

class LoadingLocationWidget extends StatelessWidget {
  const LoadingLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
      builder: (controller) => controller.loadingLocation
          ? Center(
              child: Container(
                height: 100.h,
                width: 100.w,
                decoration: Ui.getBoxDecoration(
                  color: ColorResources.white,
                  radius: 7,
                ),
                child: const Loading(),
              ),
            )
          : Container(),
    );
  }
}
