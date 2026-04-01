// ignore_for_file: public_member_api_docs
import 'package:dio/dio.dart';
import 'package:travel_mate_app/app/data/model/booking/passenger_model.dart';
import 'package:travel_mate_app/app/services/base/base_services.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/core/services/api_routes.dart';

class BookingsServices extends BaseServices {
  /// Initiate a group booking and create a Stripe PaymentIntent
  Future<Response> createGroupBooking({
    required String tripId,
    required List<PassengerModel> passengers,
  }) async {
    final body = {
      'tripId': int.tryParse(tripId) ?? tripId,
      'passengers': passengers.map((p) => p.toMap()).toList(),
    };

    try {
      // Authorization header (if required) should be set via
      // BaseServices.setAuthToken before calling this method.
      return await dio.post(ApiRoutes.bookingsGroup, data: body);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }
}
