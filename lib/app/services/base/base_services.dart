import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:travel_mate_app/app/core/constants.dart';
import 'package:travel_mate_app/app/core/services/auth_session.dart';

abstract class BaseServices {
  late final Dio dio;
  late String baseUrl;
  String? authToken;

  BaseServices() {
    String cfg = ApiConfig.baseUrl;
    if (cfg.endsWith('/api')) {
      cfg = cfg.substring(0, cfg.length - '/api'.length);
    }
    baseUrl = cfg;

    dio = Dio(BaseOptions(baseUrl: baseUrl));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final activeToken = authToken ?? AuthSession.token;
        if (activeToken != null && activeToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $activeToken';
        }
        return handler.next(options);
      },
      onError: (err, handler) {
        debugPrint('HTTP error: ${err.error} (${err.response?.statusCode})');
        return handler.next(err);
      },
    ));
  }

  /// Set the JWT auth token used by requests. Pass `null` or empty to clear.
  void setAuthToken(String? token) {
    authToken = token;
    if (token != null && token.isNotEmpty) {
      AuthSession.saveSession(authToken: token, currentUser: AuthSession.user);
      dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      AuthSession.clear();
      dio.options.headers.remove('Authorization');
    }
  }
}
