import 'package:e_commerce_with_odoo/features/location/presentation/widget/branch/branch_selected_widget.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/branch/branches_widget.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/delivery/check_delivery_location.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/delivery/delivery_locations_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/location_controller.dart';

class BranchesAndDeliveryLocationWidget extends StatelessWidget {
  const BranchesAndDeliveryLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
        builder: (controller) => controller.type == 'pick-up'
            ? controller.addressBranchSelected != null
                ? BranchSelectedWidget()
                : BranchesWidget()
            : controller.showCheckDeliveryLocation
                ? CheckDeliveryLocation()
                : DeliveryLocationsWidget());
  }
}
