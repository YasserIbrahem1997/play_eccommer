import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/empty_or_failure_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/image_tools.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/ui.dart';
import 'package:e_commerce_with_odoo/core/model/search_product/product.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/core/services/language_service.dart';
import 'package:e_commerce_with_odoo/features/search_product/presentation/controller/search_product_controller.dart';
import 'package:e_commerce_with_odoo/features/search_product/presentation/widget/text_form_field_search_product_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchProductView extends GetView<SearchProductController> {
  const SearchProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 1.sh / 12,
        title: textFormFieldSearchProduct(
          type: TextInputType.text,
          hint: Labels.searchProduct.tr,
          onChanged: (value) {
            controller.searchDebounce.add(value);
          },
        ),
        leading: backArrowAppBarWidget(),
      ),
      body: PagingListener<int, Product>(
        controller: controller.pagingController,
        builder:
            (context, state, fetchNextPage) => PagedListView<int, Product>(
              state: state,
              fetchNextPage: fetchNextPage,
              builderDelegate: PagedChildBuilderDelegate<Product>(
                itemBuilder:
                    (context, product, index) => GestureDetector(
                      onTap:
                          () =>
                              Get.toNamed(
                                Routes.productDetails,
                                arguments: {
                                  'product': product,
                                  'type': 'create',
                                },
                              )!,
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 10.r,
                          vertical: 5.r,
                        ),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                    ),
                firstPageProgressIndicatorBuilder: (_) => Loading(),
                newPageProgressIndicatorBuilder: (_) => Loading(),
                noItemsFoundIndicatorBuilder:
                    (_) => Center(
                      child: TextWidget.text(
                        Labels.noFoundProducts.tr,
                        isCenter: true,
                        size: SizeText.medium,
                        color: ColorResources.grey,
                      ),
                    ),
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
                      message: controller.pagingController.error.toString(),
                      pressRefresh: () {
                        controller.pagingController.refresh();
                      },
                    ),
                newPageErrorIndicatorBuilder:
                    (_) => EmptyOrFailureWidget(
                      message: controller.pagingController.error.toString(),
                      pressRefresh: () {
                        controller.pagingController.refresh();
                      },
                    ),
              ),
            ),
      ),
    );
  }

}
