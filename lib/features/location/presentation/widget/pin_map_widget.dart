import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../controller/location_controller.dart';

class PinMapWidget extends StatelessWidget {
  const PinMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
      builder: (controller) => controller.type == 'delivery' &&
              controller.showCheckDeliveryLocation &&
              !controller.loadingLocation
          ? Center(
              child: Icon(
                FontAwesomeIcons.mapPin,
                size: 35.r,
                color: ColorResources.red,
              ),
            )
          : Container(),
    );
  }
}
