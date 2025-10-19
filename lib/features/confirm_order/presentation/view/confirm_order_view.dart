import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/controller/confirm_order_controller.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/widget/order_date.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/widget/order_items.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/widget/order_items_item.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/widget/order_options.dart';
import 'package:e_commerce_with_odoo/features/confirm_order/presentation/widget/order_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ConfirmOrderView extends StatelessWidget {
  const ConfirmOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.confirmOrder.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: GetBuilder<ConfirmOrderController>(
        builder:
            (controller) => Padding(
              padding: EdgeInsets.all(10.r),
              child:
                  controller.loadingPage
                      ? Loading()
                      : CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(child: OrderItems()),
                          SliverList.builder(
                            itemCount: controller.productsPerItem.length,
                            itemBuilder: (context, index) {
                              return OrderItemsItem(
                                data: controller.productsPerItem[index],
                              );
                            },
                          ),
                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                OrderSummary(),
                                SizedBox(height: 15.h),
                              ],
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                OrderOptions(),
                                SizedBox(height: 15.h),
                              ],
                            ),
                          ),
                          SliverToBoxAdapter(
                            child:
                                controller.typeLocation != null &&
                                        controller.typeLocation == 'delivery'
                                    ? Column(
                                      children: [
                                        OrderDate(),
                                        SizedBox(height: 15.h),
                                      ],
                                    )
                                    : Container(),
                          ),
                        ],
                      ),
            ),
      ),
      bottomNavigationBar: GetBuilder<ConfirmOrderController>(
        builder:
            (controller) =>
                controller.loadingConfirm
                    ? SizedBox(height: 50.h, child: Loading())
                    : ButtonWidget(
                      width: 1.sw,
                      colorBtn: ColorResources.primary,
                      text: Text(
                        Labels.confirmOrder.tr,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: ColorResources.white,
                        ),
                      ),
                      onPressed: () {
                        controller.confirmOrder();
                      },
                      marginHorizontal: 5,
                      paddingVertical: 5,
                      radius: 5,
                    ),
      ),
    );
  }
}
