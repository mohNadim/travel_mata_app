// ignore_for_file: public_member_api_docs
import 'package:dio/dio.dart';
import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';
import 'package:travel_mate_app/app/services/base/base_services.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/core/services/api_routes.dart';

class TripsServices extends BaseServices {
  Future<Response> listTrips() async {
    try {
      return await dio.get(ApiRoutes.trips);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> getTrip(String id) async {
    try {
      return await dio.get(ApiRoutes.tripById(id));
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> createTrip(TripModel model) async {
    try {
      // Authorization header (if required) should be set globally via
      // BaseServices.setAuthToken(token) before calling this method.
      return await dio.post(ApiRoutes.trips, data: model.toMap());
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> updateTrip(String id, Map<String, dynamic> updates) async {
    try {
      return await dio.put(ApiRoutes.tripById(id), data: updates);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }
}
