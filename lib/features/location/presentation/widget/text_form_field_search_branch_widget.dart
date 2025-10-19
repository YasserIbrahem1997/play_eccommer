import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget textFormFieldSearchBranch({
  String? hint,
  TextInputType? type,
  ValueChanged? onChanged,
}) =>
    TextFormField(
      keyboardType: type,
      style: TextStyle(fontSize: 17.sp, color: ColorResources.text),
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
        suffixIcon: Icon(
          Icons.search,
          color: ColorResources.primary,
        ),
      ),
      onChanged: onChanged,
    );
