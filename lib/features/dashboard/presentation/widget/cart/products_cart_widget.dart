import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/empty_or_failure_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/controller/dashboard_controller.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/widget/cart/products_cart_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProductsCartWidget extends HookWidget {
  const ProductsCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();
    return GetBuilder<DashboardController>(
      builder:
          (controller) =>
              controller.loadingProductsOfCart
                  ? Loading()
                  : controller.failureProductsOfCart.isNotEmpty
                  ? Center(
                    child: EmptyOrFailureWidget(
                      message: controller.failureProductsOfCart.toString(),
                      fontSizeMessage: 20,
                      horizontalMarginWidget: 0,
                      verticalPaddingWidget: 5,
                      heightDivider: 10,
                      fontSizeButton: 15,
                      paddingHorizontalButton: 40,
                      maxHeightWidget: 180.h,
                      pressRefresh: () async {
                        await controller.getProductsOfCart(loading: true);
                      },
                    ),
                  )
                  : controller.productsOfCart.isNotEmpty
                  ? Container(
                    padding: EdgeInsets.symmetric(vertical: 5.r),
                    decoration: Ui.getBoxDecoration(
                      radius: 10,
                      color: ColorResources.borderCard,
                    ),
                    child: Scrollbar(
                      controller: scrollController,
                      scrollbarOrientation: ScrollbarOrientation.left,
                      thumbVisibility: true,
                      thickness: 2.w,
                      radius: Radius.circular(10.r),
                      child: CustomScrollView(
                        controller: scrollController,
                        slivers: [
                          SliverList.builder(
                            itemCount: controller.productsOfCart.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () async {
                                  await Get.toNamed(
                                    Routes.productDetails,
                                    arguments: {
                                      'product':
                                          controller.productsOfCart[index],
                                      'type': 'edit',
                                    },
                                  )!.then(
                                    (value) async => await controller
                                        .getProductsOfCart(loading: true),
                                  );
                                },
                                child: ProductsCartItemWidget(
                                  data: controller.productsOfCart[index],
                                  key: Key(
                                    controller.productsOfCart[index].id
                                        .toString(),
                                  ),
                                ),
                              );
                            },
                          ),
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              // دفع الزر إلى الأسفل
                              children: [
                                ButtonWidget(
                                  text: Text(
                                    'clear',
                                    style: TextStyle(
                                      color: ColorResources.primary,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onPressed: () async {
                                    await controller.clearProductsOfCart();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  : controller.productsOfCart.isEmpty
                  ? Center(
                    child: EmptyOrFailureWidget(
                      message: Labels.noFoundProducts,
                      fontSizeMessage: 20,
                      horizontalMarginWidget: 0,
                      verticalPaddingWidget: 5,
                      heightDivider: 10,
                      fontSizeButton: 15,
                      paddingHorizontalButton: 40,
                      pressRefresh: () async {
                        await controller.getProductsOfCart(loading: true);
                      },
                    ),
                  )
                  : Container(),
    );
  }
}
