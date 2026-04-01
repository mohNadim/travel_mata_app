# GetX Architecture Overview

Clean, scalable GetX architecture following SOLID principles and separation of concerns.

---

## Directory Structure

```
lib/
├── main.dart                          # App entry point
├── app/
│   ├── data/                          # Data layer (repositories, models, services)
│   │   ├── models/                    # Data models (JSON serializable)
│   │   │   ├── user_model.dart
│   │   │   └── payment_model.dart
│   │   ├── repositories/              # Repository pattern (optional)
│   │   │   └── user_repository.dart
│   │   ├── services/                  # API clients, external services
│   │   │   ├── api_client.dart        # HTTP client
│   │   │   ├── user_service.dart
│   │   │   └── auth_service.dart
│   │   └── providers/                 # Data providers (optional, for caching)
│   │
│   ├── modules/                       # Feature modules (MVC)
│   │   ├── home/
│   │   │   ├── bindings/
│   │   │   │   └── home_binding.dart
│   │   │   ├── controllers/
│   │   │   │   └── home_controller.dart
│   │   │   └── views/
│   │   │       └── home_view.dart
│   │   │
│   │   ├── user_profile/
│   │   │   ├── bindings/
│   │   │   ├── controllers/
│   │   │   ├── views/
│   │   │   └── modules/               # Nested features
│   │   │       ├── edit_profile/
│   │   │       └── settings/
│   │   │
│   │   └── auth/
│   │       ├── login/
│   │       ├── register/
│   │       └── forgot_password/
│   │
│   ├── routes/                        # Navigation routes
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   │
│   ├── core/                          # Shared utilities
│   │   ├── constants/
│   │   │   ├── colors.dart
│   │   │   ├── strings.dart
│   │   │   └── durations.dart
│   │   ├── extensions/                # Dart extensions
│   │   │   ├── string_ext.dart
│   │   │   └── date_ext.dart
│   │   ├── utils/
│   │   │   ├── logger.dart
│   │   │   └── validators.dart
│   │   ├── widgets/                   # Reusable widgets
│   │   │   ├── custom_button.dart
│   │   │   └── error_widget.dart
│   │   ├── errors/
│   │   │   └── exceptions.dart
│   │   └── mixins/
│   │       └── validators_mixin.dart
│   │
│   └── bindings/                      # Global dependency injection
│       └── initial_binding.dart       # Register global services
│
└── assets/
    ├── images/
    └── translations/
```

---

## Data Layer (Services)

Responsible for **all external communication** — APIs, databases, local storage.

### Service Pattern

```dart
// lib/app/data/services/user_service.dart

class UserService extends GetxService {
  final ApiClient _apiClient = Get.find();

  /// Fetch user by ID
  /// Throws DioException if request fails
  /// Throws FormatException if response invalid
  Future<UserModel> getUserById(String userId) async {
    final response = await _apiClient.get('/users/$userId');
    return UserModel.fromJson(response.data);
  }

  Future<List<UserModel>> searchUsers(String query) async {
    final response = await _apiClient.get(
      '/users/search',
      queryParameters: {'q': query},
    );
    return (response.data as List)
        .map((u) => UserModel.fromJson(u))
        .toList();
  }
}
```

### Repository Pattern (Optional)

Use if you need to combine multiple services or add caching:

```dart
// lib/app/data/repositories/user_repository.dart

class UserRepository {
  final UserService _userService = Get.find();
  final LocalStorage _localStorage = Get.find();

  Future<UserModel> getUserById(String userId) async {
    // Try local cache first
    final cached = await _localStorage.getUser(userId);
    if (cached != null) return cached;

    // Fetch from API
    final user = await _userService.getUserById(userId);
    
    // Cache result
    await _localStorage.saveUser(user);
    
    return user;
  }
}
```

---

## Business Layer (Controllers)

Handles **state management** and **business logic** — no UI code here.

### GetBuilder Pattern

Use for **simple, stateful** updates:

```dart
// lib/app/modules/user_profile/controllers/user_profile_controller.dart

class UserProfileController extends GetxController {
  final UserService _userService = Get.find();

  // Mutable state
  late UserModel user;
  bool isLoading = false;
  String? errorMessage;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      isLoading = true;
      user = await _userService.getUserById('current');
      errorMessage = null;
    } on DioException catch (e) {
      errorMessage = _handleError(e);
    } finally {
      isLoading = false;
      update(); // Notify listeners
    }
  }

  Future<void> updateProfile(UserModel updated) async {
    try {
      await _userService.updateUser(updated);
      user = updated;
    } catch (e) {
      errorMessage = 'Update failed: $e';
    }
    update();
  }

  String _handleError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return 'Connection timeout';
    }
    return e.message ?? 'Unknown error';
  }

  @override
  void onClose() {
    // Cleanup: cancel streams, timers, etc.
    super.onClose();
  }
}
```

### Obx Pattern (Reactive)

Use for **complex, reactive state**:

```dart
// lib/app/modules/payment/controllers/payment_controller.dart

class PaymentController extends GetxController {
  final PaymentService _paymentService = Get.find();

  // Reactive state
  final Rx<PaymentModel?> payment = Rx(null);
  final isProcessing = false.obs;
  final errorMessage = Rx<String?>(null);
  final payments = <PaymentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPayments();
  }

  Future<void> _loadPayments() async {
    try {
      isProcessing.value = true;
      payments.value = await _paymentService.getPayments();
      errorMessage.value = null;
    } on DioException catch (e) {
      errorMessage.value = e.message;
    } finally {
      isProcessing.value = false;
    }
  }

  Future<void> processPayment(PaymentModel p) async {
    try {
      isProcessing.value = true;
      payment.value = await _paymentService.processPayment(p);
      errorMessage.value = null;
    } catch (e) {
      errorMessage.value = e.toString();
      payment.value = null;
    } finally {
      isProcessing.value = false;
    }
  }
}
```

---

## Presentation Layer (Views)

Displays **UI only** — all logic delegated to controller.

### GetBuilder View

```dart
// lib/app/modules/user_profile/views/user_profile_view.dart

class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: GetBuilder<UserProfileController>(
        builder: (ctrl) {
          // Show loading
          if (ctrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Show error
          if (ctrl.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${ctrl.errorMessage}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: ctrl._loadUser,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Show profile
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(ctrl.user.name),
                Text(ctrl.user.email),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _navigateToEdit(ctrl),
                  child: const Text('Edit Profile'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _navigateToEdit(UserProfileController ctrl) {
    Get.toNamed(Routes.userProfileEdit);
  }
}
```

### Obx View (Reactive)

```dart
// lib/app/modules/payment/views/payment_list_view.dart

class PaymentListView extends GetView<PaymentController> {
  const PaymentListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payments')),
      body: Obx(() {
        // Loading state
        if (controller.isProcessing.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Error state
        if (controller.errorMessage.value != null) {
          return Center(child: Text('Error: ${controller.errorMessage.value}'));
        }

        // Empty state
        if (controller.payments.isEmpty) {
          return const Center(child: Text('No payments'));
        }

        // List state
        return ListView.builder(
          itemCount: controller.payments.length,
          itemBuilder: (context, index) {
            final payment = controller.payments[index];
            return ListTile(
              title: Text(payment.description),
              subtitle: Text('\$${payment.amount}'),
              trailing: Text(payment.status),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(Routes.paymentNew),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

---

## Dependency Injection (Bindings)

Register all dependencies at the **binding level**.

### Initial Binding (Global Services)

```dart
// lib/app/bindings/initial_binding.dart

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Register global services
    Get.lazyPut<ApiClient>(() => ApiClient());
    Get.lazyPut<UserService>(() => UserService());
    Get.lazyPut<AuthService>(() => AuthService());
    Get.lazyPut<LocalStorage>(() => LocalStorage());
  }
}
```

### Module Binding

```dart
// lib/app/modules/user_profile/bindings/user_profile_binding.dart

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Register module controller
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(),
    );
    
    // Only register module-specific services here if not global
    // Services like UserService should be global in InitialBinding
  }
}
```

### Route Configuration

```dart
// lib/app/routes/app_pages.dart

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.userProfile,
      page: () => const UserProfileView(),
      binding: UserProfileBinding(),
    ),
    GetPage(
      name: Routes.payment,
      page: () => const PaymentListView(),
      binding: PaymentBinding(),
    ),
  ];
}
```

---

## Key Principles

| Principle | Implementation |
|-----------|-----------------|
| **Single Responsibility** | Service handles data, Controller handles logic, View handles UI |
| **Dependency Injection** | Use Get.find() and Get.lazyPut() — never instantiate directly |
| **Error Handling** | Services throw errors, Controllers catch and handle, Views display |
| **State Management** | GetBuilder for simple, Obx for reactive |
| **No Tight Coupling** | Depend on services via DI, not concrete implementations |
| **Testability** | Mock services in binding, test controllers in isolation |
| **Reusability** | Services and Utils can be used across multiple features |

---

## Flow Diagram

```
User Interaction
    ↓
View (UI)
    ↓ (calls controller method)
Controller (business logic)
    ↓ (calls service method)
Service (API/Data access)
    ↓ (returns data)
Controller (updates state)
    ↓ (notifies view)
View (rebuilds with new data)
```

---

See [SKILL.md](../SKILL.md) for step-by-step implementation guidance.
