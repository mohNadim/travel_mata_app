import 'package:dio/dio.dart';
import 'package:travel_mate_app/app/data/model/auth/login_model.dart';
import 'package:travel_mate_app/app/services/base/base_services.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/core/services/api_routes.dart';

class LoginServices extends BaseServices {
  Future<Response> login(LoginModel model) async {
    try {
      final resp = await dio.post(ApiRoutes.authLogin, data: model.toMap());
      return resp;
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }
}
