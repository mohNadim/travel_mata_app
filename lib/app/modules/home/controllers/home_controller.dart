import 'package:get/get.dart';
import 'package:travel_mate_app/app/data/demo/demo_data.dart';
import 'package:travel_mate_app/app/data/model/notification/notification_model.dart';
import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';
import 'package:travel_mate_app/app/services/trip/trips_services.dart';

class HomeController extends GetxController {
  static const int _minimumVisibleTrips = 6;

  HomeController({TripsServices? tripsServices})
      : _tripsServices = tripsServices ?? TripsServices();

  final TripsServices _tripsServices;
  int selectedNavIndex = 0;
  bool isLoadingTrips = false;
  String? tripsError;
  List<TripModel> _trips = DemoData.trips;

  List<TripModel> get trips => _trips;
  List<NotificationModel> get notifications => DemoData.notifications;

  @override
  void onInit() {
    super.onInit();
    loadTrips();
  }

  Future<void> loadTrips() async {
    isLoadingTrips = true;
    tripsError = null;
    update();

    try {
      final response = await _tripsServices.listTrips();
      final data = response.data;
      final rawTrips =
          data is Map<String, dynamic> ? data['trips'] as List? : null;

      if (rawTrips != null) {
        _trips = _ensureVisibleTrips(
          rawTrips
              .whereType<Map>()
              .map(
                (trip) => TripModel.fromMap(
                  Map<String, dynamic>.from(trip),
                ),
              )
              .toList(),
        );
      } else {
        _trips = <TripModel>[];
      }
    } catch (error) {
      tripsError = error.toString();
      _trips = _ensureVisibleTrips(DemoData.trips);
    } finally {
      isLoadingTrips = false;
      update();
    }
  }

  List<TripModel> _ensureVisibleTrips(List<TripModel> source) {
    final fallback = source.isNotEmpty ? source : DemoData.trips;
    final trips = List<TripModel>.from(fallback);

    if (trips.length >= _minimumVisibleTrips || fallback.isEmpty) {
      return trips;
    }

    int extraIndex = 0;
    while (trips.length < _minimumVisibleTrips) {
      final baseTrip = fallback[extraIndex % fallback.length];
      final visibleNumber = trips.length + 1;

      trips.add(
        baseTrip.copyWith(
          id: '${baseTrip.id}-copy-$visibleNumber',
          title: '${baseTrip.title} $visibleNumber',
        ),
      );

      extraIndex++;
    }

    return trips;
  }

  void changeTab(int index) {
    if (selectedNavIndex == index) {
      return;
    }
    selectedNavIndex = index;
    update();
  }
}
