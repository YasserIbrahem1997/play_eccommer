import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/controller/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ZoomWidget extends GetView<LocationController> {
  const ZoomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GetBuilder<LocationController>(
          builder: (controller) => controller.showCheckDeliveryLocation
              ? Container(
                  margin: EdgeInsetsDirectional.only(start: 15.r, top: 10.r),
                  child: GestureDetector(
                    onTap: () => controller.checkLocationPermission(),
                    child: Container(
                      padding: EdgeInsets.all(7.r),
                      decoration: Ui.getBoxDecoration(
                          color: ColorResources.paymentDone,
                          shape: BoxShape.rectangle,
                          radius: 10),
                      child: Icon(
                        Icons.my_location,
                        color: ColorResources.white,
                        size: 25.r,
                      ),
                    ),
                  ),
                )
              : Container(),
        ),
        Container(
          margin: EdgeInsetsDirectional.only(end: 15.r, top: 10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => controller.zoomIn(),
                child: Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: Ui.getBoxDecoration(
                      color: ColorResources.paymentDone,
                      shape: BoxShape.rectangle,
                      radius: 10),
                  child: Icon(
                    Icons.add,
                    color: ColorResources.white,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              GestureDetector(
                onTap: () => controller.zoomOut(),
                child: Container(
                  padding: EdgeInsets.all(7.r),
                  decoration: Ui.getBoxDecoration(
                      color: ColorResources.paymentDone,
                      shape: BoxShape.rectangle,
                      radius: 10),
                  child: Icon(
                    Icons.remove,
                    color: ColorResources.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
