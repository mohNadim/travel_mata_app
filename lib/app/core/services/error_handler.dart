// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dio/dio.dart';

class AppError {
  final String message;
  final int? statusCode;

  const AppError({required this.message, this.statusCode});

  @override
  String toString() => message;
}



class ErrorHandler {
  static AppError parse(Object? error) {
    try {
      if (error is DioException) {
        final resp = error.response;
        final status = resp?.statusCode;

        switch (error.type) {
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return const AppError(
                message: 'انتهت مهلة الاتصال. حاول مرة أخرى.');
          case DioExceptionType.cancel:
            return const AppError(message: 'تم إلغاء الطلب.');
          case DioExceptionType.badCertificate:
            return const AppError(message: 'مشكلة في شهادة الأمان.');
          case DioExceptionType.badResponse:
            final data = resp?.data;
            String msg = 'استجابة غير متوقعة من الخادم.';
            if (data != null) {
              try {
                if (data is Map && data.containsKey('message')) {
                  msg = data['message'].toString();
                } else {
                  msg = data.toString();
                }
              } catch (_) {
                msg = data.toString();
              }
            }
            return AppError(message: msg, statusCode: status);
          case DioExceptionType.unknown:
            if (error.error is SocketException) {
              return const AppError(
                  message: 'لا يوجد اتصال بالإنترنت. تحقق من الشبكة.');
            }
            return AppError(message: error.message ?? 'حدث خطأ غير معروف.');
          default:
            return AppError(
                message: error.message ?? 'خطأ في الاتصال بالخدمة.');
        }
      }

      if (error is DioException) {
        final resp = error.response;
        final status = resp?.statusCode;
        String msg = 'خطأ في الاتصال بالخادم.';

        final typeStr = error.type.toString().toLowerCase();
        if (typeStr.contains('timeout')) {
          msg = 'انتهت مهلة الاتصال. حاول مرة أخرى.';
        } else if (typeStr.contains('cancel')) {
          msg = 'تم إلغاء الطلب.';
        } else if (error.error is SocketException) {
          msg = 'لا يوجد اتصال بالإنترنت. تحقق من الشبكة.';
        } else if (resp?.data != null) {
          final data = resp!.data;
          try {
            if (data is Map && data.containsKey('message')) {
              msg = data['message'].toString();
            } else {
              msg = data.toString();
            }
          } catch (_) {
            msg = data.toString();
          }
        }
        return AppError(message: msg, statusCode: status);
      }

      if (error is SocketException) {
        return const AppError(message: 'لا يوجد اتصال بالإنترنت.');
      }

      if (error is FormatException) {
        return const AppError(message: 'خطأ في تنسيق البيانات.');
      }

      return AppError(message: error?.toString() ?? 'حدث خطأ غير متوقع.');
    } catch (e) {
      return const AppError(message: 'حدث خطأ أثناء معالجة الخطأ.');
    }
  }
}
