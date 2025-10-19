import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/branches_and_delivery_location_widget.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/google_map_widget.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/pin_map_widget.dart';
import 'package:e_commerce_with_odoo/features/location/presentation/widget/type_screen_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widget/loading_location_widget.dart';

class LocationView extends StatelessWidget {
  const LocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.location.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: Stack(
        children: [
          GoogleMapWidget(),
          TypeScreenWidget(),
          PinMapWidget(),
          LoadingLocationWidget(),
          BranchesAndDeliveryLocationWidget(),
        ],
      ),
    );
  }
}
