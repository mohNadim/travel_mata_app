import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/data/model/order/order_preview.dart';
import 'package:travel_mate_app/app/modules/orders/controllers/orders_controller.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../../home/widgets/home_sections.dart';
import '../../home/widgets/travel_widgets.dart';
import '../widgets/order_filter_button.dart';

class OrdersTabView extends GetView<OrdersController> {
  const OrdersTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final OrdersController ordersController =
        Get.isRegistered<OrdersController>()
            ? Get.find<OrdersController>()
            : Get.put(OrdersController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HomeHeader(title: 'Home'),
        const SizedBox(height: 14),
        GetBuilder<OrdersController>(
          init: ordersController,
          builder: (ordersController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F4F3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OrderFilterButton(
                            title: 'Ready',
                            active: ordersController.selectedOrderState ==
                                OrderState.ready,
                            onTap: () => ordersController.changeOrderState(
                              OrderState.ready,
                            ),
                          ),
                        ),
                        Expanded(
                          child: OrderFilterButton(
                            title: 'Pending',
                            active: ordersController.selectedOrderState ==
                                OrderState.pending,
                            onTap: () => ordersController.changeOrderState(
                              OrderState.pending,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 14),
                    child: Column(
                      children: ordersController.filteredOrders
                          .map(
                            (order) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: OrderCard(
                                order: order,
                                onPrimaryTap: () => Get.toNamed(
                                  Routes.ORDER_DETAILS,
                                  arguments: order,
                                ),
                                onSecondaryTap:
                                    order.status == OrderState.pending
                                        ? () => Get.toNamed(
                                              Routes.ORDER_DETAILS,
                                              arguments: order,
                                            )
                                        : null,
                              ),
                            ),
                          )
                          .toList(growable: false),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
