import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';

class CheckoutArgs {
  const CheckoutArgs({
    required this.trip,
    required this.passengerCount,
    this.contactName,
    this.contactPhone,
  });

  final TripModel trip;
  final int passengerCount;
  final String? contactName;
  final String? contactPhone;
}
