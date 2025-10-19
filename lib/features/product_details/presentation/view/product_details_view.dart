import 'package:e_commerce_with_odoo/core/global_widgets/image_tools.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/my_divider.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/services/language_service.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/controller/product_details_controller.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/widget/add_to_cart_widget.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/widget/allergens_widget.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/widget/nutritional_information_widget.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/widget/recommended_products_widget.dart';
import 'package:e_commerce_with_odoo/features/product_details/presentation/widget/type_quantity_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../../core/res/images.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    // i use tag because i open duplicate product details
    // and i want use new controller with every product details opened
    // and if i use extends GetView<ProductDetailsController> it will get default controller without tag and will show error
    // so i deleted extends GetView<ProductDetailsController> and create controller with tag
    final productId = Get.arguments?['product']?.id ?? 'default';
    final controller = Get.find<ProductDetailsController>(
      tag: productId.toString(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.productDetails.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 1.sw,
                  decoration: Ui.getBoxDecoration(color: ColorResources.white),
                  child: ImageTools.image(
                    fit: BoxFit.cover,
                    url: controller.product.image,
                  ),
                ),
                // i should write tag with every GetBuilder without tag i will show error
                GetBuilder<ProductDetailsController>(
                  tag: productId.toString(),
                  builder:
                      (controller) => IconButton(
                        onPressed: () async {
                          controller.jobDebounce.add('clickFavourite');
                        },
                        icon: CircleAvatar(
                          radius: 17.r,
                          backgroundColor: ColorResources.primary.withValues(
                            alpha: .2,
                          ),
                          child: Icon(
                            FontAwesomeIcons.solidHeart,
                            color:
                                controller.product.isFavorite
                                    ? ColorResources.primary.withValues(
                                      alpha: .4,
                                    )
                                    : ColorResources.white,
                            size: 20.r,
                          ),
                        ),
                      ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Text(
                    Get.find<LanguageService>().isEn
                        ? controller.product.nameEn
                        : controller.product.nameAr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ColorResources.text,
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  controller.product.description.isNotEmpty
                      ? Column(
                        children: [
                          Text(
                            controller.product.description,
                            style: TextStyle(
                              color: ColorResources.text,
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                        ],
                      )
                      : Container(),

                  Row(
                    children: [
                      GetBuilder<ProductDetailsController>(
                        tag: productId.toString(),
                        builder:
                            (controller) => Flexible(
                              child: Text(
                                '${controller.price} '.toString(),
                                style: TextStyle(
                                  color: ColorResources.primary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                      ),
                      ImageTools.image(
                        url: Images.priceIcon,
                        height: 15.r,
                        width: 15.r,
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  myDivider(),
                  SizedBox(height: 30.h),
                  controller.product.allergens.isNotEmpty
                      ? Column(
                        children: [AllergensWidget(), SizedBox(height: 10.h)],
                      )
                      : Container(),
                  controller.product.naturalInfo.isNotEmpty
                      ? Column(
                        children: [
                          NutritionalInformationWidget(controller: controller),
                          SizedBox(height: 30.h),
                        ],
                      )
                      : Container(),
                  !controller.product.isUnit
                      ? Column(
                        children: [
                          TypeQuantityWidget(),
                          SizedBox(height: 30.h),
                        ],
                      )
                      : Container(),
                  controller.product.alternativeProducts.isNotEmpty
                      ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget.textColorBlackFontBold(
                            Labels.recommendedProducts.tr,
                            size: SizeText.medium,
                          ),
                          Container(
                            margin: EdgeInsets.only(bottom: 30.r),
                            child: RecommendedProductsWidget(),
                          ),
                        ],
                      )
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:
          controller.type == 'create' ? AddToCartWidget() : SizedBox(),
    );
  }
}
