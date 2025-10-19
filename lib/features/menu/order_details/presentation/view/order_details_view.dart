import 'package:e_commerce_with_odoo/core/global_widgets/back_arrow_appbar_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/button_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/loading_widget.dart';
import 'package:e_commerce_with_odoo/core/global_widgets/my_divider.dart';
import 'package:e_commerce_with_odoo/core/res/colors.dart';
import 'package:e_commerce_with_odoo/core/res/labels.dart';
import 'package:e_commerce_with_odoo/features/menu/order_details/presentation/widget/order_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controller/order_details_controller.dart';
import '../widget/order_items.dart';
import '../widget/order_items_item.dart';
import '../widget/order_summary.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Labels.confirmOrder.tr),
        leading: backArrowAppBarWidget(),
      ),
      body: GetBuilder<OrderDetailsController>(
        builder:
            (controller) => Padding(
              padding: EdgeInsets.all(10.r),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        OrderDetailsWidget(),
                        SizedBox(height: 15.h),
                        myDivider(),
                        SizedBox(height: 15.h),
                      ],
                    ),
                  ),
                  SliverToBoxAdapter(child: OrderItems()),
                  SliverList.builder(
                    itemCount: controller.order!.products.length,
                    itemBuilder: (context, index) {
                      return OrderItemsItem(
                        data: controller.order!.products[index],
                      );
                    },
                  ),
                  SliverToBoxAdapter(
                    child: Column(
                      children: [OrderSummary(), SizedBox(height: 15.h)],
                    ),
                  ),
                ],
              ),
            ),
      ),
      bottomNavigationBar: GetBuilder<OrderDetailsController>(
        builder:
            (controller) =>
                controller.loadingOrderAgain
                    ? SizedBox(height: 50.h, child: Loading())
                    : ButtonWidget(
                      width: 1.sw,
                      colorBtn: ColorResources.primary,
                      text: Text(
                        Labels.orderAgain.tr,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: ColorResources.white,
                        ),
                      ),
                      onPressed: () {
                        controller.orderAgain();
                      },
                      marginHorizontal: 5,
                      paddingVertical: 5,
                      radius: 5,
                    ),
      ),
    );
  }
}
