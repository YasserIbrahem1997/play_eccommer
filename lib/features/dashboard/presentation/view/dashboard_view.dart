import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/text_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/core/routes/app_routes.dart';
import 'package:e_commerce_with_odoo/core/services/auth_service.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/image_tools.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/widget/cart/dialog_cart.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/widget/favorite.dart';
import 'package:e_commerce_with_odoo/features/dashboard/presentation/widget/products_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../controller/dashboard_controller.dart';
import '../widget/category.dart';

class DashboardView extends HookWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(() => Get.find<DashboardController>());
    final scrollController = useScrollController();
    final currentPage = useState(0);

    useEffect(() {
      final arguments = Get.arguments;
      if (arguments != null && arguments['refresh'] == true) {
        controller.checkForRefreshAfterConfirmOrder();
      }

      scrollController.addListener(() {
        if (scrollController.offset > (1.sh / 2)) {
          controller.isScrolled.value = true;
        } else if (scrollController.offset <= (1.sh / 2)) {
          controller.isScrolled.value = false;
        }
      });

      return () {
        scrollController.removeListener(() {});
        scrollController.dispose();
      };
    }, [Get.arguments]);

    return Scaffold(
      body: GetBuilder<DashboardController>(
        builder:
            (controller) => Stack(
              alignment: Alignment.bottomCenter,
              children: [
                RefreshIndicator(
                  onRefresh: () async {
                    controller.pagingControllerFavoriteProducts.refresh();

                    await Future.wait([
                      controller.geCategory(),
                      controller.getProductsOfCart(loading: true),
                    ]);
                  },
                  color: Colors.blue,
                  backgroundColor: Colors.white,
                  child: CustomScrollView(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      Obx(
                        () => SliverAppBar(
                          pinned: true,
                          backgroundColor:
                              controller.isScrolled.value
                                  ? ColorResources.primary
                                  : Colors.transparent,
                          title: CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.transparent,
                            child: GetBuilder<DashboardController>(
                              builder:
                                  (controller) => ImageTools.image(
                                    fit: BoxFit.contain,
                                    url: controller.companyImage,
                                    base64Encode: true,
                                  ),
                            ),
                          ),
                          leadingWidth: Get.width / 2.8,
                          leading: GestureDetector(
                            onTap: () => controller.openDialogDeliveryService(),
                            child: Container(
                              color:
                                  controller.isScrolled.value
                                      ? ColorResources.primary
                                      : Colors.transparent,
                              margin: EdgeInsetsDirectional.only(start: 5.r),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        FontAwesomeIcons.mapPin,
                                        color: ColorResources.white,
                                        size: 11.sp,
                                      ),
                                      SizedBox(width: 2.w),
                                      GetBuilder<DashboardController>(
                                        builder:
                                            (
                                              controller,
                                            ) => TextWidget.textColorWhite(
                                              controller.addressLocation != null
                                                  ? controller.addressLocationType ==
                                                          'delivery'
                                                      ? Labels
                                                          .deliveryService
                                                          .tr
                                                      : Labels.pickUpService.tr
                                                  : Labels.selectLocation.tr,
                                              size: SizeText.small,
                                            ),
                                      ),
                                      SizedBox(width: 2.w),
                                      Icon(
                                        FontAwesomeIcons.angleDown,
                                        color: ColorResources.white,
                                        size: 11.sp,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 2.h),
                                  GetBuilder<DashboardController>(
                                    builder:
                                        (controller) =>
                                            controller.addressLocation != null
                                                ? TextWidget.textColorWhite2(
                                                  controller.addressLocation
                                                      .toString(),
                                                  size: SizeText.small,
                                                )
                                                : Container(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          actions: [
                            IconButton(
                              onPressed: () async {
                                await Get.toNamed(Routes.search)!.then((value) {
                                  controller.getProductsOfCart(loading: true);
                                });
                              },
                              icon: Icon(
                                Icons.search,
                                color: ColorResources.white,
                                size: 25.sp,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Get.toNamed(Routes.menu);
                              },
                              icon: Icon(
                                Icons.person_pin,
                                color: ColorResources.white,
                                size: 25.sp,
                              ),
                            ),
                          ],
                          expandedHeight:
                              controller.banners.isNotEmpty ? 1.sh / 2 : null,
                          flexibleSpace: FlexibleSpaceBar(
                            background:
                                controller.loadingCategories
                                    ? AspectRatio(
                                      aspectRatio: 2,
                                      child: Loading(),
                                    )
                                    : controller.banners.isNotEmpty
                                    ? Stack(
                                      children: [
                                        CarouselSlider.builder(
                                          options: CarouselOptions(
                                            aspectRatio: 1,
                                            height: 1.sh / 1.89,
                                            viewportFraction: 1,
                                            initialPage: 0,
                                            enableInfiniteScroll: true,
                                            reverse: false,
                                            autoPlay: true,
                                            autoPlayInterval: Duration(
                                              seconds: 3,
                                            ),
                                            autoPlayAnimationDuration: Duration(
                                              milliseconds: 800,
                                            ),
                                            autoPlayCurve: Curves.fastOutSlowIn,
                                            enlargeCenterPage: true,
                                            enlargeFactor: 0.0,
                                            scrollDirection: Axis.horizontal,
                                            onPageChanged: (index, reason) {
                                              currentPage.value = index;
                                            },
                                          ),
                                          itemCount: controller.banners.length,
                                          itemBuilder: (
                                            BuildContext context,
                                            int itemIndex,
                                            int pageViewIndex,
                                          ) {
                                            return ImageTools.image(
                                              width: 1.sw,
                                              url:
                                                  controller
                                                      .banners[itemIndex]
                                                      .image,
                                              fit: BoxFit.cover,
                                              cache: true,
                                            );
                                          },
                                        ),
                                        Positioned(
                                          bottom: 30.h,
                                          left: 0.0,
                                          right: 0.0,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10.r,
                                            ),
                                            child: Wrap(
                                              spacing: 4.w,
                                              // المسافة الأفقية بين العناصر
                                              runSpacing: 4.h,
                                              // المسافة العمودية بين الأسطر
                                              alignment: WrapAlignment.center,
                                              children: List.generate(
                                                controller.banners.length,
                                                (index) => Container(
                                                  margin: EdgeInsets.symmetric(
                                                    horizontal: 4.r,
                                                  ),
                                                  width:
                                                      currentPage.value ==
                                                                  index &&
                                                              controller
                                                                      .banners
                                                                      .length <=
                                                                  5
                                                          ? 60.w
                                                          : currentPage.value ==
                                                                  index &&
                                                              controller
                                                                      .banners
                                                                      .length >
                                                                  5
                                                          ? 45.w
                                                          : currentPage.value !=
                                                                  index &&
                                                              controller
                                                                      .banners
                                                                      .length >
                                                                  5
                                                          ? 25.w
                                                          : 30.w,
                                                  height: 8.h,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        currentPage.value ==
                                                                index
                                                            ? Colors.white
                                                            : Colors.white
                                                                .withValues(
                                                                  alpha: 0.5,
                                                                ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          4.r,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                    : Container(),
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Obx(
                          () =>
                              Get.find<AuthService>().user.value.auth
                                  ? FavoriteWidget(
                                    width: Get.width / 1.5,
                                    count: 2,
                                  )
                                  : Container(),
                        ),
                      ),
                      SliverPersistentHeader(
                        pinned: controller.categories.isNotEmpty,
                        delegate: CategoryWidget(),
                      ),
                      ProductsWidget(),
                    ],
                  ),
                ),
                controller.productsOfCart.isNotEmpty
                    ? DialogCartWidget()
                    : Container(),
              ],
            ),
      ),
    );
  }
}
