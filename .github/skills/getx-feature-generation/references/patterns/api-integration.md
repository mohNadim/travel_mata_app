# API Integration Pattern

Complete guide for integrating API services with controllers and proper error handling.

---

## API Client Setup

### Base API Client

```dart
// lib/app/data/services/api_client.dart

class ApiClient {
  late final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.example.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  ApiClient() {
    // Add interceptors
    _dio.interceptors.add(AuthInterceptor());
    _dio.interceptors.add(LoggingInterceptor());
    _dio.interceptors.add(ErrorInterceptor());
  }

  /// GET request
  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// POST request
  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return _dio.post(path, data: data, options: options);
  }

  /// PUT request
  Future<Response<dynamic>> put(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return _dio.put(path, data: data, options: options);
  }

  /// DELETE request
  Future<Response<dynamic>> delete(
    String path, {
    Object? data,
    Options? options,
  }) async {
    return _dio.delete(path, data: data, options: options);
  }
}
```

### Authentication Interceptor

```dart
class AuthInterceptor extends QueuedInterceptor {
  final AuthService _authService = Get.find();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add token to headers
    final token = _authService.token;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Refresh token if expired
    if (err.response?.statusCode == 401) {
      _authService.logout();
      Get.offAllNamed(Routes.login);
    }
    handler.next(err);
  }
}
```

### Error Handling Interceptor

```dart
class ErrorInterceptor extends InterceptorsWrapper {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message = 'Unknown error';

    if (err.type == DioExceptionType.badResponse) {
      message = err.response?.data['message'] ?? 'Server error';
    } else if (err.type == DioExceptionType.connectionTimeout) {
      message = 'Connection timeout';
    } else if (err.type == DioExceptionType.receiveTimeout) {
      message = 'Receive timeout';
    } else if (err.type == DioExceptionType.connectionError) {
      message = 'No internet connection';
    }

    print('API Error: $message');
    handler.next(err);
  }
}
```

---

## Service with Error Handling

### User Service Example

```dart
// lib/app/data/services/user_service.dart

class UserService extends GetxService {
  final ApiClient _apiClient = Get.find();
  static const String _endpoint = '/users';

  /// Fetch all users with pagination
  /// 
  /// Throws [DioException] if network error
  /// Throws [FormatException] if response invalid
  /// 
  /// Returns list of [UserModel]
  Future<List<UserModel>> getUsers({
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _apiClient.get(
        _endpoint,
        queryParameters: {
          'page': page,
          'page_size': pageSize,
        },
      );

      // Validate response
      if (response.data is! Map<String, dynamic>) {
        throw FormatException('Invalid response format');
      }

      // Parse users list
      final usersList = (response.data['data'] as List?)
          ?.map((json) => UserModel.fromJson(json))
          .toList();

      if (usersList == null || usersList.isEmpty) {
        return [];
      }

      return usersList;
    } on DioException {
      rethrow; // Let controller handle
    } catch (e) {
      throw Exception('Failed to parse users: $e');
    }
  }

  /// Fetch single user by ID
  /// 
  /// Throws [DioException] if not found or network error
  /// Throws [FormatException] if response invalid
  Future<UserModel> getUserById(String userId) async {
    try {
      final response = await _apiClient.get('$_endpoint/$userId');

      if (response.data is! Map<String, dynamic>) {
        throw FormatException('Invalid response format');
      }

      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('User not found');
      }
      rethrow;
    }
  }

  /// Create new user
  /// 
  /// Throws [DioException] if validation fails or network error
  /// Throws [FormatException] if response invalid
  Future<UserModel> createUser(CreateUserRequest request) async {
    try {
      final response = await _apiClient.post(
        _endpoint,
        data: request.toJson(),
      );

      if (response.data is! Map<String, dynamic>) {
        throw FormatException('Invalid response format');
      }

      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        // Validation error
        final errors = e.response?.data['errors'] as Map<String, dynamic>?;
        throw ValidationException(errors ?? {});
      }
      rethrow;
    }
  }

  /// Update user
  /// 
  /// Throws [DioException] if not found or network error
  /// Throws [ValidationException] if validation fails
  Future<UserModel> updateUser(
    String userId,
    UpdateUserRequest request,
  ) async {
    try {
      final response = await _apiClient.put(
        '$_endpoint/$userId',
        data: request.toJson(),
      );

      if (response.data is! Map<String, dynamic>) {
        throw FormatException('Invalid response format');
      }

      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        final errors = e.response?.data['errors'] as Map<String, dynamic>?;
        throw ValidationException(errors ?? {});
      }
      rethrow;
    }
  }

  /// Delete user
  /// 
  /// Throws [DioException] if not found or network error
  Future<void> deleteUser(String userId) async {
    try {
      await _apiClient.delete('$_endpoint/$userId');
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('User not found');
      }
      rethrow;
    }
  }
}
```

---

## Controller with API Integration

### GetBuilder Pattern

```dart
class UserListController extends GetxController {
  final UserService _userService = Get.find();

  // State
  List<UserModel> users = [];
  bool isLoading = false;
  String? errorMessage;
  int currentPage = 1;
  bool hasMorePages = true;

  @override
  void onInit() {
    super.onInit();
    _loadUsers();
  }

  /// Load initial users
  Future<void> _loadUsers() async {
    try {
      isLoading = true;
      errorMessage = null;
      currentPage = 1;
      update();

      users = await _userService.getUsers(
        page: currentPage,
        pageSize: 10,
      );

      hasMorePages = users.length >= 10;
      isLoading = false;
    } on DioException catch (e) {
      errorMessage = _handleNetworkError(e);
      isLoading = false;
    } catch (e) {
      errorMessage = 'Unexpected error: $e';
      isLoading = false;
    }
    update();
  }

  /// Load next page of users
  Future<void> loadMore() async {
    if (!hasMorePages || isLoading) return;

    try {
      currentPage++;
      final newUsers = await _userService.getUsers(
        page: currentPage,
        pageSize: 10,
      );

      users.addAll(newUsers);
      hasMorePages = newUsers.length >= 10;
    } on DioException catch (e) {
      errorMessage = _handleNetworkError(e);
      currentPage--; // Reset page number
    } catch (e) {
      errorMessage = 'Failed to load more: $e';
      currentPage--;
    }
    update();
  }

  /// Delete user
  Future<void> deleteUser(String userId) async {
    try {
      await _userService.deleteUser(userId);
      users.removeWhere((u) => u.id == userId);
      Get.snackbar('Success', 'User deleted');
    } on DioException catch (e) {
      Get.snackbar('Error', _handleNetworkError(e));
    } catch (e) {
      Get.snackbar('Error', '$e');
    }
    update();
  }

  String _handleNetworkError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return 'Connection timeout. Check your internet.';
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return 'Receive timeout. Server is slow.';
    } else if (e.type == DioExceptionType.badResponse) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) return 'Unauthorized. Please login again.';
      if (statusCode == 403) return 'Forbidden. You don\'t have access.';
      if (statusCode == 404) return 'Not found.';
      if (statusCode == 500) return 'Server error. Try again later.';
      return 'Server error: $statusCode';
    } else if (e.type == DioExceptionType.connectionError) {
      return 'No internet connection.';
    }
    return 'Unknown error: ${e.message}';
  }
}
```

### Reactive Pattern (Obx)

```dart
class UserListController extends GetxController {
  final UserService _userService = Get.find();

  // Reactive state
  final users = <UserModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);
  final currentPage = 1.obs;
  final hasMorePages = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      currentPage.value = 1;

      users.value = await _userService.getUsers(
        page: currentPage.value,
        pageSize: 10,
      );

      hasMorePages.value = users.length >= 10;
    } on DioException catch (e) {
      errorMessage.value = _handleNetworkError(e);
    } catch (e) {
      errorMessage.value = 'Unexpected error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (!hasMorePages.value || isLoading.value) return;

    try {
      currentPage.value++;
      final newUsers = await _userService.getUsers(
        page: currentPage.value,
        pageSize: 10,
      );

      users.addAll(newUsers);
      hasMorePages.value = newUsers.length >= 10;
    } on DioException catch (e) {
      errorMessage.value = _handleNetworkError(e);
      currentPage.value--;
    } catch (e) {
      errorMessage.value = 'Failed to load more: $e';
      currentPage.value--;
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      await _userService.deleteUser(userId);
      users.removeWhere((u) => u.id == userId);
      Get.snackbar('Success', 'User deleted');
    } on DioException catch (e) {
      Get.snackbar('Error', _handleNetworkError(e));
    }
  }

  String _handleNetworkError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Check your internet.';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout. Server is slow.';
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        return 'Error $code: ${e.response?.data['message'] ?? 'Server error'}';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return 'Unknown error: ${e.message}';
    }
  }
}
```

---

## Custom Exceptions

```dart
// lib/app/core/errors/exceptions.dart

class ValidationException implements Exception {
  final Map<String, dynamic> errors;

  ValidationException(this.errors);

  @override
  String toString() {
    return errors.values.first?.toString() ?? 'Validation error';
  }
}

class NetworkException implements Exception {
  final String message;
  final DioException? originalError;

  NetworkException(this.message, {this.originalError});

  @override
  String toString() => message;
}

class AuthenticationException implements Exception {
  final String message;

  AuthenticationException(this.message);

  @override
  String toString() => message;
}
```

---

## View with API Loading

```dart
class UserListView extends GetView<UserListController> {
  const UserListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller._loadUsers,
          ),
        ],
      ),
      body: GetBuilder<UserListController>(
        builder: (ctrl) {
          // Loading state
          if (ctrl.isLoading && ctrl.users.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error state
          if (ctrl.errorMessage != null && ctrl.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${ctrl.errorMessage}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: ctrl._loadUsers,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Empty state
          if (ctrl.users.isEmpty) {
            return const Center(child: Text('No users found'));
          }

          // List with pagination
          return ListView.builder(
            itemCount: ctrl.users.length + (ctrl.hasMorePages ? 1 : 0),
            itemBuilder: (context, index) {
              // Load more indicator
              if (index == ctrl.users.length) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: ctrl.loadMore,
                      child: const Text('Load More'),
                    ),
                  ),
                );
              }

              final user = ctrl.users[index];
              return ListTile(
                title: Text(user.name),
                subtitle: Text(user.email),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _confirmDelete(user.id),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmDelete(String userId) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete User'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              controller.deleteUser(userId);
              Get.back();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
```

---

See [SKILL.md](../SKILL.md) for complete feature generation workflow.
