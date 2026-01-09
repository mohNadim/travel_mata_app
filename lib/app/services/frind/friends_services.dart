// ignore_for_file: public_member_api_docs
import 'package:dio/dio.dart';
import 'package:travel_mate_app/app/services/base/base_services.dart';
import 'package:travel_mate_app/app/core/services/error_handler.dart';
import 'package:travel_mate_app/app/core/services/api_routes.dart';

class FriendsServices extends BaseServices {
  Future<Response> searchByPhone(String phone) async {
    try {
      return await dio
          .post(ApiRoutes.friendsSearch, data: {'phone_number': phone});
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> sendRequest(int friendId, {String? category}) async {
    final body = {
      'friend_id': friendId,
      if (category != null) 'category': category
    };
    try {
      return await dio.post(ApiRoutes.friendsRequest, data: body);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> listFriends() async {
    try {
      return await dio.get(ApiRoutes.friendsList);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }

  Future<Response> respondRequest(
      {required int requestId,
      required String status,
      required int senderId}) async {
    final body = {
      'request_id': requestId,
      'status': status,
      'sender_id': senderId
    };
    try {
      return await dio.put(ApiRoutes.friendsRespond, data: body);
    } on DioException catch (e) {
      throw ErrorHandler.parse(e);
    } catch (e) {
      throw ErrorHandler.parse(e);
    }
  }
}
