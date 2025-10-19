import 'package:e_commerce_with_odoo/core/global_widgets/image_tools.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/product.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/services/language_service.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/routes/app_routes.dart';

class ProductsItemWidget extends GetView<DashboardController> {
  const ProductsItemWidget({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () async => await Get.toNamed(
            Routes.productDetails,
            arguments: {'product': product, 'type': 'create'},
          )!.then((value) {
            controller.isScrolled.value = false;
            controller.pagingControllerFavoriteProducts.refresh();
            controller.pagingControllerProducts.refresh();
            controller.getProductsOfCart(loading: true);
          }),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.r, vertical: 5.r),
        decoration: Ui.getBoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            // بداية التدرج (من الأعلى)
            end: Alignment.topCenter,
            // نهاية التدرج (إلى الأسفل)
            colors: [
              Colors.grey.withValues(alpha: 0.7),
              // لون خفيف في الأعلى لمحاكاة الظل
              Colors.grey.withValues(alpha: 0.1),
              // تلاشي إلى الشفافية في الأسفل
            ],
            stops: const [0.0, 0.5], // تحديد مدى التدرج,
          ),
          color: ColorResources.white,
          radius: 10,
        ),
        child: Stack(
          alignment: AlignmentDirectional.topEnd,
          children: [
            Column(
              children: [
                AspectRatio(
                  aspectRatio: 1.7,
                  child: ImageTools.image(
                    fit: BoxFit.contain,
                    url: product.image,
                  ),
                ),
                Container(
                  width: 1.sw,
                  padding: EdgeInsets.all(10.r),
                  child: TextWidget.text(
                    Get.find<LanguageService>().isEn
                        ? product.nameEn
                        : product.nameAr,
                    size: SizeText.medium,
                    isOverflow: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
