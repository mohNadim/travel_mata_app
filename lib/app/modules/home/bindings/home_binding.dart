import 'package:get/get.dart';
import 'package:travel_mate_app/app/modules/orders/bindings/orders_binding.dart';
import 'package:travel_mate_app/app/modules/settings/bindings/settings_binding.dart';
import 'package:travel_mate_app/app/services/trip/trips_services.dart';

import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TripsServices>(() => TripsServices());
    Get.lazyPut<HomeController>(
      () => HomeController(tripsServices: Get.find<TripsServices>()),
    );
    OrdersBinding().dependencies();
    SettingsBinding().dependencies();
  }
}
