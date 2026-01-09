// ignore_for_file: public_member_api_docs
import 'package:dio/dio.dart';
import 'package:travel_mate_app/app/services/base/base_services.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/core/services/api_routes.dart';

class NotificationsServices extends BaseServices {
  Future<Response> listNotifications() async {
    try {
      return await dio.get(ApiRoutes.notificationsList);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> markAsRead(String id) async {
    try {
      return await dio.put(ApiRoutes.notificationMarkRead(id));
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }
}
