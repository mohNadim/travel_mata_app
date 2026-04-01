class AuthSession {
  static String? token;
  static Map<String, dynamic>? user;

  static bool get isLoggedIn => token != null && token!.isNotEmpty;

  static void saveSession({
    required String authToken,
    Map<String, dynamic>? currentUser,
  }) {
    token = authToken;
    user = currentUser;
  }

  static void clear() {
    token = null;
    user = null;
  }
}
