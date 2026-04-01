import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/modules/orders/views/orders_tab_view.dart';
import 'package:travel_mate_app/app/modules/settings/views/settings_tab_view.dart';

import '../controllers/home_controller.dart';
import '../widgets/home_sections.dart';
import '../widgets/travel_widgets.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1F0),
      body: SafeArea(
        child: GetBuilder<HomeController>(
          builder: (homeController) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 22),
                    child: _buildSection(homeController),
                  ),
                ),
                TravelBottomNav(
                  currentIndex: homeController.selectedNavIndex,
                  onTap: homeController.changeTab,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSection(HomeController homeController) {
    switch (homeController.selectedNavIndex) {
      case 1:
        return const OrdersTabView();
      case 2:
        return NotificationTabSection(controller: homeController);
      case 3:
        return const SettingsTabView();
      default:
        return HomeTabSection(controller: homeController);
    }
  }
}
