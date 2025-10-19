import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/auth/register/presentation/widget/register_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.register.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.r),
        child: SingleChildScrollView(
          child: RegisterDetailsWidget(),
        ),
      ),
    );
  }
}
