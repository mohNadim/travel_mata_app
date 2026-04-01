import 'package:get/get.dart';
import 'package:travel_mate_app/app/data/demo/demo_data.dart';
import 'package:travel_mate_app/app/data/model/order/order_preview.dart';

class OrdersController extends GetxController {
  OrderState selectedOrderState = OrderState.pending;

  final List<OrderPreview> orders = [
    OrderPreview(
      id: 'ord-1',
      trip: DemoData.trips[0],
      destination: 'To Al Boldan Restaurant',
      status: OrderState.pending,
      members: 4,
      pricePerPerson: 85,
      hotelTitle: 'Blodan Trip',
      about:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Arcu odio dictumst habitant vel at pellentesque. Risus egestas pulvinar luctus in scelerisque.',
      facilities: ['View', 'Pool', 'Breakfast', 'Lunch'],
    ),
    OrderPreview(
      id: 'ord-2',
      trip: DemoData.trips[1],
      destination: 'To Al Boldan Restaurant',
      status: OrderState.pending,
      members: 2,
      pricePerPerson: 90,
      hotelTitle: 'Blodan Trip',
      about:
          'Comfy mountain escape with warm rooms, quick transport and a curated local food plan for couples and small groups.',
      facilities: ['View', 'Breakfast', 'Lunch'],
    ),
    OrderPreview(
      id: 'ord-3',
      trip: DemoData.trips[2],
      destination: 'To Al Boldan Restaurant',
      status: OrderState.ready,
      members: 4,
      pricePerPerson: 85,
      hotelTitle: 'Blodan Trip',
      about:
          'A ready-to-go booking with confirmed seats, transport, and restaurant access. Perfect if you want a quick departure.',
      facilities: ['View', 'Pool', 'Wifi'],
    ),
    OrderPreview(
      id: 'ord-4',
      trip: DemoData.trips[0],
      destination: 'To Al Boldan Restaurant',
      status: OrderState.ready,
      members: 3,
      pricePerPerson: 82,
      hotelTitle: 'Blodan Trip',
      about:
          'Your reservation is confirmed. The room, transfer and meal plan are aligned with the selected departure date.',
      facilities: ['Breakfast', 'Lunch', 'Wifi'],
    ),
  ];

  List<OrderPreview> get filteredOrders => orders
      .where((order) => order.status == selectedOrderState)
      .toList(growable: false);

  void changeOrderState(OrderState state) {
    if (selectedOrderState == state) {
      return;
    }
    selectedOrderState = state;
    update();
  }
}
