import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';

enum OrderState {
  ready,
  pending,
}

class OrderPreview {
  const OrderPreview({
    required this.id,
    required this.trip,
    required this.destination,
    required this.status,
    required this.members,
    required this.pricePerPerson,
    required this.hotelTitle,
    required this.about,
    required this.facilities,
  });

  final String id;
  final TripModel trip;
  final String destination;
  final OrderState status;
  final int members;
  final num pricePerPerson;
  final String hotelTitle;
  final String about;
  final List<String> facilities;
}
