import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/features/auth/login/presentation/controller/login_controller.dart';
import 'package:e_commerce_with_odoo/features/auth/login/presentation/widget/text_form_field_login_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginDetailsWidget extends HookWidget {
  const LoginDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(() => Get.find<LoginController>());
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final isPassword = useState(true);

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 33.h),
          TextWidget.textColorBlackFontBold(Labels.phone.tr,
              size: SizeText.medium),
          textFormFieldLogin(
            hint: Labels.hintPhone.tr,
            type: TextInputType.number,
            validatorMessage: Labels.enterPhone.tr,
            onSaved: (input) =>
                controller.currentUser.value.setPhone = input!.trim(),
            onEditingComplete: () {
              FocusScope.of(context).nextFocus();
            },
          ),
          TextWidget.textColorBlackFontBold(Labels.password.tr,
              size: SizeText.medium),
          textFormFieldLogin(
            hint: Labels.hintPassword.tr,
            type: TextInputType.emailAddress,
            isPassword: isPassword.value,
            suffix: true,
            suffixPressed: () => isPassword.value = !isPassword.value,
            validatorMessage: Labels.enterPassword.tr,
            onSaved: (input) =>
                controller.currentUser.value.setPassword = input!.trim(),
            onEditingComplete: () {
              FocusScope.of(context).unfocus();
            },
          ),
          SizedBox(
            height: 10.h,
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
            GetBuilder<LoginController>(
              builder: (controller) => controller.loadingLogin
                  ? Loading()
                  : ButtonWidget(
                      width: 1.sw,
                      colorBtn: ColorResources.primary,
                      paddingVertical: 10,
                      radius: 10,
                      text: TextWidget.textColorWhiteFontBold(Labels.login.tr,
                          size: SizeText.large),
                      onPressed: () {
                        Get.focusScope?.unfocus();
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          controller.login();
                        }
                      }),
            ),
            SizedBox(height: 15.h),
            GestureDetector(
              onTap: () => Get.toNamed(Routes.phoneVerification),
              child: TextWidget.textColorBlack(Labels.needToRegister.tr,
                  size: SizeText.medium),
            ),
            SizedBox(height: 20.h),
            TextWidget.textColorBlack(Labels.forgetPassword.tr,
                size: SizeText.medium),
            SizedBox(height: 30.h),
            TextWidget.textColorBlack(Labels.privacyPolicy.tr,
                size: SizeText.medium, isUnderline: true),
          ])
        ],
      ),
    );
  }
}
