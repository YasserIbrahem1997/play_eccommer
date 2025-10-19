import 'package:e_commerce_with_odoo/core/global_widgets/empty_or_failure_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/product.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/widget/favorite_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../controller/dashboard_controller.dart';

class FavoriteWidget extends HookWidget {
  const FavoriteWidget({required this.width, required this.count, super.key});

  final double width;
  final int count;

  @override
  Widget build(BuildContext context) {
    final showFavorite = useState(true);

    return GetBuilder<DashboardController>(
      builder: (controller) {
        return showFavorite.value
            ? Column(
              children: [
                SizedBox(height: 10.h),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 5.r),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 17.r,
                        backgroundColor: ColorResources.primary.withValues(
                          alpha: .1,
                        ),
                        child: Icon(
                          FontAwesomeIcons.solidHeart,
                          color: ColorResources.primary,
                          size: 20.r,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      TextWidget.textColorBlackFontBold(
                        Labels.favourite.tr,
                        size: SizeText.medium,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5.h),
                SizedBox(
                  height: 160.h,
                  child: PagingListener<int, Product>(
                    controller: controller.pagingControllerFavoriteProducts,
                    builder:
                        (
                          context,
                          state,
                          fetchNextPage,
                        ) => PagedListView<int, Product>(
                          scrollDirection: Axis.horizontal,
                          state: state,
                          fetchNextPage: fetchNextPage,
                          builderDelegate: PagedChildBuilderDelegate<Product>(
                            itemBuilder:
                                (context, product, index) => GestureDetector(
                                  onTap:
                                      () async => await Get.toNamed(
                                        Routes.productDetails,
                                        arguments: {
                                          'product': product,
                                          'type': 'create',
                                        },
                                      )!.then((value) {
                                        controller
                                            .pagingControllerFavoriteProducts
                                            .refresh();
                                        controller.pagingControllerProducts
                                            .refresh();
                                        controller.getProductsOfCart(
                                          loading: true,
                                        );
                                      }),
                                  child: FavoriteItemWidget(
                                    width: Get.width / 1.5,
                                    data: product,
                                  ),
                                ),
                            firstPageProgressIndicatorBuilder: (_) => Loading(),
                            newPageProgressIndicatorBuilder: (_) => Loading(),
                            noItemsFoundIndicatorBuilder: (_) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                showFavorite.value = false;
                              });
                              return Center(
                                child: TextWidget.text(
                                  Labels.noFoundProducts.tr,
                                  isCenter: true,
                                  size: SizeText.medium,
                                  color: ColorResources.grey,
                                ),
                              );
                            },
                            noMoreItemsIndicatorBuilder:
                                (_) => Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(20.r),
                                    child: TextWidget.text(
                                      Labels.upToDate.tr,
                                      isCenter: true,
                                      size: SizeText.medium,
                                      color: ColorResources.grey,
                                    ),
                                  ),
                                ),
                            firstPageErrorIndicatorBuilder:
                                (_) => EmptyOrFailureWidget(
                                  maxHeightWidget: 140.h,
                                  fontSizeMessage: 16,
                                  heightDivider: 20,
                                  verticalPaddingWidget: 10,
                                  horizontalMarginWidget: 0,
                                  horizontalPaddingWidget: 5,
                                  horizontalPaddingScrollbar: 25,
                                  buttonNameRefresh:
                                      controller
                                              .pagingControllerFavoriteProducts
                                              .error
                                              .toString()
                                              .contains(
                                                Labels.odooSessionExpired.tr,
                                              )
                                          ? false
                                          : true,
                                  buttonName:
                                      controller
                                              .pagingControllerFavoriteProducts
                                              .error
                                              .toString()
                                              .contains(
                                                Labels.odooSessionExpired.tr,
                                              )
                                          ? Labels.login.tr
                                          : Labels.refresh.tr,
                                  message:
                                      controller
                                          .pagingControllerFavoriteProducts
                                          .error
                                          .toString(),
                                  pressRefresh: () async {
                                    if (controller
                                        .pagingControllerFavoriteProducts
                                        .error
                                        .toString()
                                        .contains(
                                          Labels.odooSessionExpired.tr,
                                        )) {
                                      await Get.toNamed(Routes.login)!.then(
                                        (value) =>
                                            controller
                                                .pagingControllerFavoriteProducts
                                                .refresh(),
                                      );
                                    } else {
                                      controller
                                          .pagingControllerFavoriteProducts
                                          .refresh();
                                    }
                                  },
                                ),
                            newPageErrorIndicatorBuilder:
                                (_) => EmptyOrFailureWidget(
                                  maxHeightWidget: 140.h,
                                  fontSizeMessage: 16,
                                  heightDivider: 20,
                                  verticalPaddingWidget: 10,
                                  horizontalMarginWidget: 0,
                                  horizontalPaddingWidget: 5,
                                  horizontalPaddingScrollbar: 25,
                                  buttonNameRefresh:
                                      controller
                                              .pagingControllerFavoriteProducts
                                              .error
                                              .toString()
                                              .contains(
                                                Labels.odooSessionExpired.tr,
                                              )
                                          ? false
                                          : true,
                                  buttonName:
                                      controller
                                              .pagingControllerFavoriteProducts
                                              .error
                                              .toString()
                                              .contains(
                                                Labels.odooSessionExpired.tr,
                                              )
                                          ? Labels.login.tr
                                          : Labels.refresh.tr,
                                  message:
                                      controller
                                          .pagingControllerFavoriteProducts
                                          .error
                                          .toString(),
                                  pressRefresh: () async {
                                    if (controller
                                        .pagingControllerFavoriteProducts
                                        .error
                                        .toString()
                                        .contains(
                                          Labels.odooSessionExpired.tr,
                                        )) {
                                      await Get.toNamed(Routes.login)!.then(
                                        (value) =>
                                            controller
                                                .pagingControllerFavoriteProducts
                                                .refresh(),
                                      );
                                    } else {
                                      controller
                                          .pagingControllerFavoriteProducts
                                          .refresh();
                                    }
                                  },
                                ),
                          ),
                        ),
                  ),
                ),
              ],
            )
            : Container();
      },
    );
  }
}
