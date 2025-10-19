import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/core/services/auth_service.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:e_commerce_with_odoo/features/menu/setting/presentation/controller/setting_controller.dart';
import 'package:e_commerce_with_odoo/features/menu/setting/presentation/widget/setting_item_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../../../core/global_widgets/image_tools.dart';
import '../../../../../core/global_widgets/ui.dart';
import '../../../../../core/res/images.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.setting.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 15.r),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Obx(
                () =>
                    Get.find<AuthService>().user.value.auth
                        ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Column(
                                children: [
                                  Container(
                                    height: 125.sp,
                                    width: 125.sp,
                                    decoration: Ui.getBoxDecoration(
                                      radius: 30,
                                      color: ColorResources.white,
                                      borderColor: ColorResources.text,
                                      widthBorder: 1.r,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(30.r),
                                      child:
                                          Get.find<AuthService>()
                                                  .user
                                                  .value
                                                  .userImage
                                                  .isNotEmpty
                                              ? ImageTools.image(
                                                url:
                                                    Get.find<AuthService>()
                                                        .user
                                                        .value
                                                        .userImage,
                                                fit: BoxFit.fill,
                                                base64Encode: true,
                                              )
                                              : ImageTools.image(
                                                url: Images.userProfile,
                                                fit: BoxFit.contain,
                                              ),
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  TextWidget.text(
                                    Get.find<AuthService>().user.value.username,
                                    color: ColorResources.text,
                                    size: SizeText.medium,
                                    isBold: true,
                                    isCenter: true,
                                  ),
                                  SizedBox(height: 10.h),
                                  Get.find<DashboardController>().loyalty > 0
                                      ? Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TextWidget.text(
                                            Labels.loyalty.tr,
                                            color: ColorResources.primary,
                                            size: SizeText.medium,
                                            isBold: true,
                                            isCenter: true,
                                          ),
                                          TextWidget.text(
                                            Get.find<DashboardController>()
                                                .loyalty
                                                .toStringAsFixed(2),
                                            color: ColorResources.text,
                                            size: SizeText.medium,
                                            isCenter: true,
                                          ),
                                        ],
                                      )
                                      : Container(),
                                ],
                              ),
                            ),
                            settingItemWidget(
                              icon: FontAwesomeIcons.user,
                              text: Labels.myProfile.tr,
                              sizeIcon: 20,
                              onTap: () {
                                Get.toNamed(Routes.profile);
                              },
                            ),
                            settingItemWidget(
                              icon: Icons.list_alt_sharp,
                              text: Labels.myOrders.tr,
                              sizeIcon: 22,
                              onTap: () {
                                Get.toNamed(Routes.myOrders);
                              },
                            ),
                            settingItemWidget(
                              icon: Icons.payments,
                              text: Labels.payment.tr,
                              sizeIcon: 22,
                              onTap: () {
                                Get.toNamed(Routes.payment);
                              },
                            ),
                          ],
                        )
                        : Column(
                          children: [
                            settingItemWidget(
                              icon: Icons.login,
                              text: Labels.login.tr,
                              sizeIcon: 22,
                              onTap: () {
                                Get.toNamed(Routes.login);
                              },
                            ),
                            settingItemWidget(
                              icon: FontAwesomeIcons.idCard,
                              text: Labels.register.tr,
                              sizeIcon: 20,
                              onTap: () {
                                Get.toNamed(Routes.phoneVerification);
                              },
                            ),
                          ],
                        ),
              ),
              settingItemWidget(
                icon: FontAwesomeIcons.language,
                text: Labels.language.tr,
                sizeIcon: 18,
                onTap: () {
                  Get.toNamed(Routes.language);
                },
              ),
              Obx(
                () =>
                    Get.find<AuthService>().user.value.auth
                        ? Get.find<SettingController>().clearDataLoading.value
                            ? Loading()
                            : settingItemWidget(
                              icon: Icons.logout,
                              text: Labels.logout.tr,
                              sizeIcon: 22,
                              onTap: () {
                                Get.find<SettingController>().logout();
                              },
                            )
                        : Container(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
