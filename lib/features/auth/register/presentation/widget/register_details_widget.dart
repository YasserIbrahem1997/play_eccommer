import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/features/auth/register/presentation/controller/register_controller.dart';
import 'package:e_commerce_with_odoo/features/auth/register/presentation/widget/text_form_field_register_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RegisterDetailsWidget extends HookWidget {
  const RegisterDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(() => Get.find<RegisterController>());
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPassword = useState(true);

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 73.h),
          TextWidget.textColorBlackFontBold(Labels.firstName.tr,
              size: SizeText.medium),
          textFormFieldRegister(
            hint: Labels.hintFirstName.tr,
            controller: firstNameController,
            validatorText: firstNameController.text,
            type: TextInputType.text,
            validatorMessage: Labels.enterFirstName.tr,
            onEditingComplete: () {
              FocusScope.of(context).nextFocus();
            },
          ),
          TextWidget.textColorBlackFontBold(Labels.lastName.tr,
              size: SizeText.medium),
          textFormFieldRegister(
            hint: Labels.hintLastName.tr,
            controller: lastNameController,
            validatorText: lastNameController.text,
            type: TextInputType.text,
            validatorMessage: Labels.enterLastName.tr,
            onEditingComplete: () {
              FocusScope.of(context).nextFocus();
            },
          ),
          TextWidget.textColorBlackFontBold(Labels.password.tr,
              size: SizeText.medium),
          textFormFieldRegister(
            hint: Labels.hintPassword.tr,
            controller: passwordController,
            validatorText: passwordController.text,
            type: TextInputType.emailAddress,
            isPassword: isPassword.value,
            suffix: true,
            suffixPressed: () => isPassword.value = !isPassword.value,
            onSaved: (input) =>
                controller.currentUser.value.setPassword = input!.trim(),
            validatorMessage: Labels.enterPassword.tr,
            onEditingComplete: () {
              FocusScope.of(context).unfocus();
            },
          ),
          SizedBox(
            height: 10.h,
          ),
          GetBuilder<RegisterController>(
            builder: (controller) => controller.loadingRegister
                ? Loading()
                : ButtonWidget(
                    width: 1.sw,
                    colorBtn: ColorResources.primary,
                    paddingVertical: 10,
                    radius: 10,
                    text: TextWidget.textColorWhiteFontBold(Labels.register.tr,
                        size: SizeText.large),
                    onPressed: () {
                      Get.focusScope?.unfocus();
                      if (formKey.currentState!.validate()) {
                        controller.currentUser.value.setPhone = controller.phoneNumber;
                        controller.currentUser.value.setName =
                            '${firstNameController.text.trim().toString()} ${lastNameController.text.trim().toString()}';
                        formKey.currentState!.save();
                        controller.register();
                      }
                    }),
          ),
          SizedBox(height: 15.h),
          GestureDetector(
            onTap: () => Get.offAndToNamed(Routes.login),
            child: TextWidget.textColorBlack(Labels.alreadyHaveAccount.tr,
                size: SizeText.medium),
          ),
          SizedBox(
            height: 40.h,
          ),
        ],
      ),
    );
  }
}
