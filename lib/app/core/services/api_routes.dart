// ignore_for_file: public_member_api_docs
class ApiRoutes {
  // Auth
  static const String authRegister = '/api/auth/register';
  static const String authLogin = '/api/auth/login';

  // Trips
  static const String trips = '/api/trips';
  static String tripById(String id) => '/api/trips/$id';

  // Bookings
  static const String bookingsGroup = '/api/bookings/group';
  static const String bookingsWebhook = '/api/bookings/webhook';

  // Friends
  static const String friendsSearch = '/api/friends/search';
  static const String friendsRequest = '/api/friends/request';
  static const String friendsList = '/api/friends/list';
  static const String friendsRespond = '/api/friends/respond';

  // Notifications
  static const String notificationsList = '/api/notifications/';
  static String notificationMarkRead(String id) =>
      '/api/notifications/$id/read';
}
