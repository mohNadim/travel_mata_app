---
name: getx-feature-generation
description: 'Create new GetX features, pages, and controllers with clean code. Use when: generating new modules, pages, or business logic with GetX CLI while maintaining SOLID principles, proper naming conventions, and separation of concerns.'
argument-hint: 'Feature name and scope (e.g., "user profile page", "payment controller")'
user-invocable: true
---

# GetX Feature Generation with Clean Code

Generate new GetX features, pages, and controllers while maintaining high code quality and architectural best practices.

## When to Use

- Creating new feature modules (pages, controllers, services)
- Scaling existing features with new business logic
- Onboarding new pages to the app
- Refactoring or creating API integration layers
- Setting up state management with reactive or builder patterns

## Process Overview

This skill guides you through:
1. **Planning**: Define feature scope, dependencies, and architecture
2. **Generation**: Use GetX CLI to scaffold files
3. **Implementation**: Code controllers, views, and services with clean code
4. **Validation**: Apply clean code checklist and verify structure

---

## Step 1: Plan the Feature

Before running GetX CLI, define:

- **Feature Name**: Descriptive, matches folder structure (snake_case)
- **Scope**: Is this a full module (with routes), page, controller, or service?
- **Dependencies**: What GetX patterns? (GetBuilder, Obx, Service, API client?)
- **State Management**: Will this use GetBuilder (stateful), Obx (reactive), or both?
- **API Integration**: Does this controller fetch/post data? Which service?

### Quick Checklist
- [ ] Feature has a clear, single responsibility
- [ ] Naming is crystal clear (e.g., `user_profile_page`, not `page`)
- [ ] Dependencies on other modules identified
- [ ] State management approach decided
- [ ] Error handling strategy defined

---

## Step 2: Generate with GetX CLI

Use the [GetX CLI scaffolding template](./references/getx-cli-commands.md) to create consistent structure.

### Full Module Generation
```bash
get create page:feature_name
```
This creates: `lib/app/modules/feature_name/` with controller, binding, and view.

### Controller-Only
```bash
get create controller:feature_name --on=feature_path
```

### Service (API/Business Logic)
```bash
get create provider:api_service_name --on=path
```

**Output Structure**:
```
lib/app/modules/feature_name/
├── bindings/
│   └── feature_name_binding.dart
├── controllers/
│   └── feature_name_controller.dart
├── views/
│   └── feature_name_view.dart
└── modules/  (if nested features)
```

---

## Step 3: Implement with Clean Code

### 3a. Controller (Business Logic & State)

Follow the [controller checklist](./references/clean-code-checklist.md):

**Key Principles**:
- **Single Responsibility**: Controller handles ONE feature domain
- **Reactive State**: Mark state variables with `Rx<T>` or use `final observable = Rx(value)`
- **Clear Naming**: `user` (not `u` or `userData`), `isLoading` (not `loading`)
- **Error Handling**: Try-catch with specific error types, return meaningful messages
- **Documentation**: Document public methods, complex logic, and state variables

**Example Controller (GetBuilder Pattern)**:
```dart
class UserProfileController extends GetxController {
  final UserService _userService = Get.find();

  // State variables
  late UserModel user;
  bool isLoading = false;
  String? errorMessage;

  @override
  void onInit() async {
    super.onInit();
    await _loadUserProfile();
  }

  /// Loads user profile from API
  /// Throws [Exception] if network error
  Future<void> _loadUserProfile() async {
    try {
      isLoading = true;
      user = await _userService.getUserProfile();
      errorMessage = null;
    } on DioException catch (e) {
      errorMessage = 'Network error: ${e.message}';
    } catch (e) {
      errorMessage = 'Unexpected error: $e';
    } finally {
      isLoading = false;
      update(); // Notify GetBuilder listeners
    }
  }

  Future<void> updateUserProfile(UserModel updatedUser) async {
    // Implementation with error handling
  }
}
```

**Example Controller (Reactive Pattern - Obx)**:
```dart
class UserProfileController extends GetxController {
  final UserService _userService = Get.find();

  // Reactive variables
  final Rx<UserModel?> user = Rx(null);
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);

  @override
  void onInit() async {
    super.onInit();
    await _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      isLoading.value = true;
      user.value = await _userService.getUserProfile();
      errorMessage.value = null;
    } on DioException catch (e) {
      errorMessage.value = 'Network error: ${e.message}';
    } catch (e) {
      errorMessage.value = 'Unexpected error: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
```

### 3b. View (UI Layer)

**Key Principles**:
- **Minimal Logic**: Views only display data and call controller methods
- **Separation**: Business logic → controller, UI → view
- **Error Display**: Show `controller.errorMessage` in UI
- **State Binding**: Use GetBuilder or Obx consistently

**Example View (GetBuilder)**:
```dart
class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: GetBuilder<UserProfileController>(
        builder: (ctrl) {
          if (ctrl.isLoading) return const LoadingWidget();
          if (ctrl.errorMessage != null) {
            return ErrorWidget(message: ctrl.errorMessage!);
          }
          return ProfileContentWidget(user: ctrl.user);
        },
      ),
    );
  }
}
```

**Example View (Obx - Reactive)**:
```dart
class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: Obx(() {
        if (controller.isLoading.value) return const LoadingWidget();
        if (controller.errorMessage.value != null) {
          return ErrorWidget(message: controller.errorMessage.value!);
        }
        return ProfileContentWidget(user: controller.user.value);
      }),
    );
  }
}
```

### 3c. Binding (Dependency Injection)

**Key Principles**:
- **Explicit Dependencies**: Declare all controller dependencies in binding
- **Lazy Loading**: Use `Get.lazyPut()` for controllers not always needed
- **Service Registration**: Only bind here if not registered globally

```dart
class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Register controller
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(),
      tag: '', // Optional: use tags for multiple instances
    );
    // Only bind services here if not globally registered
    // Otherwise, assume services are in main binding
  }
}
```

### 3d. Services (API & Business Logic)

**Key Principles**:
- **Single Responsibility**: One service per domain (UserService, PaymentService)
- **Error Propagation**: Don't swallow errors; let controller handle them
- **Type Safety**: Use models, not dynamic responses
- **Documentation**: Document all public methods

```dart
class UserService extends GetxService {
  final ApiClient _apiClient = Get.find();

  /// Fetches user profile from API
  /// Throws [DioException] if request fails
  /// Throws [Exception] if response parsing fails
  Future<UserModel> getUserProfile() async {
    final response = await _apiClient.get('/users/profile');
    return UserModel.fromJson(response.data);
  }

  /// Updates user profile
  /// Throws [DioException] if request fails
  Future<void> updateUserProfile(UserModel user) async {
    await _apiClient.put('/users/profile', data: user.toJson());
  }
}
```

---

## Step 4: Validation & Clean Code Checklist

Before marking the feature complete, verify [./references/clean-code-checklist.md](./references/clean-code-checklist.md):

- [ ] **Naming**: Clear, snake_case for files/folders, camelCase for variables
- [ ] **Controllers**: Single responsibility, error handling, proper state management
- [ ] **Views**: Minimal logic, use GetBuilder/Obx correctly, error/loading states displayed
- [ ] **Services**: Well-documented, error propagation, type-safe
- [ ] **Dependency Injection**: All dependencies in binding
- [ ] **Error Handling**: Try-catch blocks with meaningful messages
- [ ] **SOLID Principles**: No huge controllers, dependencies injected, no tight coupling
- [ ] **Code Comments**: Complex logic documented, public methods have doc comments
- [ ] **Testing**: Unit tests for controller logic, mock services

---

## Architecture Reference

See [./references/getx-architecture.md](./references/getx-architecture.md) for diagrams and detailed architectural patterns.

---

## Common Patterns

| Pattern | When | File |
|---------|------|------|
| **GetBuilder** | Simple, stateful UI updates | [builder-pattern.md](./references/patterns/builder-pattern.md) |
| **Obx** | Reactive state with observables | [reactive-pattern.md](./references/patterns/reactive-pattern.md) |
| **API + Controller** | Fetch/post data, complex logic | [api-integration.md](./references/patterns/api-integration.md) |
| **Nested Modules** | Feature inside feature | [nested-modules.md](./references/patterns/nested-modules.md) |

---

## Troubleshooting

- **Controller not binding?** Check binding registration in routes
- **State not updating in view?** Verify you're calling `update()` (GetBuilder) or `.value = ` (Obx)
- **Service not found?** Ensure service is registered in main binding before accessing with `Get.find()`
- **Tight coupling?** Review dependencies; use injection instead of direct imports

---

## Next Steps

After creating a feature:
1. Add routes in `lib/app/routes/` (if module-level navigation needed)
2. Write unit tests in `test/` (mock services, test controller logic)
3. Verify layout on multiple screen sizes
4. Run `flutter analyze` to catch style issues
