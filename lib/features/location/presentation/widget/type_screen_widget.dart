import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/controller/location_controller.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/zoom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TypeScreenWidget extends StatelessWidget {
  const TypeScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GetBuilder<LocationController>(
          builder: (controller) => Container(
            padding: EdgeInsets.symmetric(vertical: 10.r),
            decoration: Ui.getBoxDecoration(color: ColorResources.primary),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    controller.type = 'delivery';
                    controller.messageCheckDeliveryLocation =
                        Labels.selectLocation.tr;
                    controller.checkLocationPermission();
                  },
                  child: Container(
                    margin: EdgeInsetsDirectional.only(start: 10.r),
                    padding:
                        EdgeInsets.symmetric(vertical: 5.r, horizontal: 10.r),
                    decoration: BoxDecoration(
                      color: controller.type == 'delivery'
                          ? ColorResources.background
                          : ColorResources.dropdownSelect,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: TextWidget.text(
                      Labels.deliveryService.tr,
                      size: SizeText.medium,
                      color: controller.type == 'delivery'
                          ? ColorResources.text
                          : ColorResources.card1,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    controller.type = 'pick-up';
                    controller.checkLocationPermission();
                  },
                  child: Container(
                    margin: EdgeInsetsDirectional.only(start: 10.r),
                    padding:
                        EdgeInsets.symmetric(vertical: 5.r, horizontal: 10.r),
                    decoration: BoxDecoration(
                      color: controller.type == 'pick-up'
                          ? ColorResources.background
                          : ColorResources.dropdownSelect,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: TextWidget.text(
                      Labels.pickUpService.tr,
                      size: SizeText.medium,
                      color: controller.type == 'pick-up'
                          ? ColorResources.text
                          : ColorResources.card1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        ZoomWidget(),
      ],
    );
  }
}
