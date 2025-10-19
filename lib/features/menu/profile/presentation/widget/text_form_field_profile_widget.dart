import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget textFormFieldProfile({
  String? hint,
  String? validatorText,
  String? validatorMessage,
  TextEditingController? controller,
  TextInputType? type,
  FormFieldSetter<String>? onSaved,
  VoidCallback? onEditingComplete,
}) =>
    Container(
      margin: EdgeInsets.only(bottom: 28.r, top: 5),
      child: TextFormField(
        inputFormatters: type == TextInputType.number
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
        keyboardType: type,
        controller: controller,
        validator: (validatorText) {
          if (validatorText!.isEmpty) {
            return validatorMessage;
          } else {
            if (hint == Labels.hintEmail &&
                !RegExp(r"^([a-zA-Z0-9_\-.]+)@([a-zA-Z0-9_\-.]+)\.([a-zA-Z]{2,5})$")
                    .hasMatch(validatorText)) {
              return Labels.validateEmail.tr;
            } else if (hint == Labels.hintPhone &&
                !RegExp(r"^[0-9\-+\s]{9,15}$").hasMatch(validatorText)) {
              return Labels.validatePhone.tr;
            }
          }
          return null;
        },
        // to move next editText
        onSaved: onSaved,
        onEditingComplete: onEditingComplete,
        style: TextStyle(fontSize: 12.sp, color: ColorResources.text),
        cursorColor: ColorResources.hint,
        decoration: Ui.getInputDecoration(
          fillColor: ColorResources.white,
          hintText: hint,
          hintFontSize: 15,
          hintColor: ColorResources.grey,
          contentPadding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 0),
          border: true,
          borderRadius: 7,
          borderColor: ColorResources.borderCard,
        ),
      ),
    );
