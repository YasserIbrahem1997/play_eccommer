import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/menu/profile/presentation/widget/button_edit_widget.dart';
import 'package:e_commerce_with_odoo/features/menu/profile/presentation/widget/profile_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.userProfile.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: ProfileDetailsWidget(),
      bottomNavigationBar: ButtonEditWidget(),
    );
  }
}
