# Nested Modules Pattern

Guide for creating complex features with nested sub-modules while maintaining clean architecture.

---

## Overview

Nested modules allow you to organize large features into smaller, logical sub-features. For example, a `user_profile` module might contain `edit_profile` and `settings` sub-modules.

**When to use**:
- Feature has multiple, independent sub-features
- Sub-features have their own controllers and views
- Need navigation between sub-sections
- Feature is large and complex

**Structure**:
```
lib/app/modules/feature_name/
├── bindings/
│   └── feature_name_binding.dart
├── controllers/
│   └── feature_name_controller.dart
├── views/
│   └── feature_name_view.dart
└── modules/              # <- Nested subfeatures
    ├── sub_feature_1/
    ├── sub_feature_2/
    └── sub_feature_3/
```

---

## Example: User profile with nested modules

### Step 1: Generate parent module

```bash
get create page:user_profile
```

Output:
```
lib/app/modules/user_profile/
├── bindings/
│   └── user_profile_binding.dart
├── controllers/
│   └── user_profile_controller.dart
└── views/
    └── user_profile_view.dart
```

### Step 2: Create nested sub-modules

```bash
get create page:edit --on=lib/app/modules/user_profile/modules
get create page:settings --on=lib/app/modules/user_profile/modules
get create page:preferences --on=lib/app/modules/user_profile/modules
```

Output:
```
lib/app/modules/user_profile/
├── bindings/
│   └── user_profile_binding.dart
├── controllers/
│   └── user_profile_controller.dart
├── views/
│   └── user_profile_view.dart
└── modules/
    ├── edit/
    │   ├── bindings/
    │   │   └── edit_binding.dart
    │   ├── controllers/
    │   │   └── edit_controller.dart
    │   └── views/
    │       └── edit_view.dart
    ├── settings/
    │   ├── bindings/
    │   ├── controllers/
    │   └── views/
    └── preferences/
        ├── bindings/
        ├── controllers/
        └── views/
```

---

## Implementation

### Parent Controller

The parent controller manages navigation between sub-modules:

```dart
// lib/app/modules/user_profile/controllers/user_profile_controller.dart

class UserProfileController extends GetxController {
  final UserService _userService = Get.find();

  // State
  late UserModel user;
  bool isLoading = false;
  String? errorMessage;

  // Active tab
  final activeTab = 0.obs; // 0: View, 1: Edit, 2: Settings

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      isLoading = true;
      user = await _userService.getProfile();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Failed to load profile';
    } finally {
      isLoading = false;
      update();
    }
  }

  /// Navigate to edit tab
  void goToEdit() {
    activeTab.value = 1;
  }

  /// Navigate to settings tab
  void goToSettings() {
    activeTab.value = 2;
  }

  /// Refresh user data
  Future<void> refreshUser() async {
    await _loadUser();
  }
}
```

### Parent View (Tab-based)

```dart
// lib/app/modules/user_profile/views/user_profile_view.dart

class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          bottom: TabBar(
            onTap: (index) => controller.activeTab.value = index,
            tabs: const [
              Tab(text: 'View'),
              Tab(text: 'Edit'),
              Tab(text: 'Settings'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildViewTab(),
            _buildEditTab(),
            _buildSettingsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildViewTab() {
    return GetBuilder<UserProfileController>(
      builder: (ctrl) {
        if (ctrl.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ctrl.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${ctrl.errorMessage}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: ctrl.refreshUser,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(ctrl.user.avatar),
                radius: 50,
              ),
              const SizedBox(height: 16),
              Text(ctrl.user.name,
                  style: Theme.of(context).textTheme.titleLarge),
              Text(ctrl.user.email),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: ctrl.goToEdit,
                child: const Text('Edit Profile'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: ctrl.goToSettings,
                child: const Text('Settings'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEditTab() {
    return GetBuilder<EditController>(
      builder: (ctrl) {
        if (ctrl == null) {
          return const Center(child: Text('Loading...'));
        }
        return const EditView();
      },
    );
  }

  Widget _buildSettingsTab() {
    return GetBuilder<SettingsController>(
      builder: (ctrl) {
        if (ctrl == null) {
          return const Center(child: Text('Loading...'));
        }
        return const SettingsView();
      },
    );
  }
}
```

### Alternative: Navigation-based (separate routes)

Instead of tabs, navigate to sub-modules as separate routes:

```dart
// lib/app/modules/user_profile/views/user_profile_view.dart

class UserProfileView extends GetView<UserProfileController> {
  const UserProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: GetBuilder<UserProfileController>(
        builder: (ctrl) {
          if (ctrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (ctrl.errorMessage != null) {
            return Center(child: Text('Error: ${ctrl.errorMessage}'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(ctrl.user.avatar),
                  radius: 50,
                ),
                const SizedBox(height: 16),
                Text(ctrl.user.name),
                Text(ctrl.user.email),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _navigateToEdit,
                    child: const Text('Edit Profile'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _navigateToSettings,
                    child: const Text('Settings'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _navigateToEdit() {
    Get.toNamed(Routes.userProfileEdit);
  }

  void _navigateToSettings() {
    Get.toNamed(Routes.userProfileSettings);
  }
}
```

### Sub-module Controller (Edit)

```dart
// lib/app/modules/user_profile/modules/edit/controllers/edit_controller.dart

class EditController extends GetxController {
  final UserService _userService = Get.find();
  final UserProfileController _parentController =
      Get.find<UserProfileController>();

  // Form state
  late String name;
  late String email;
  bool isSubmitting = false;
  String? errorMessage;

  @override
  void onInit() {
    super.onInit();
    // Initialize from parent data
    name = _parentController.user.name;
    email = _parentController.user.email;
  }

  Future<void> updateProfile() async {
    try {
      isSubmitting = true;
      errorMessage = null;
      update();

      final updatedUser = _parentController.user.copyWith(
        name: name,
        email: email,
      );

      await _userService.updateUser(updatedUser);

      // Update parent controller
      _parentController.user = updatedUser;
      _parentController.update();

      Get.snackbar('Success', 'Profile updated');
      Get.back(); // Return to parent
    } catch (e) {
      errorMessage = 'Update failed: $e';
    } finally {
      isSubmitting = false;
      update();
    }
  }

  void cancel() {
    Get.back();
  }
}
```

### Sub-module View (Edit)

```dart
// lib/app/modules/user_profile/modules/edit/views/edit_view.dart

class EditView extends GetView<EditController> {
  const EditView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditController>(
      builder: (ctrl) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                initialValue: ctrl.name,
                onChanged: (val) => ctrl.name = val,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                initialValue: ctrl.email,
                onChanged: (val) => ctrl.email = val,
                decoration: const InputDecoration(
                  labelText: 'Email',
                ),
              ),
              const SizedBox(height: 24),
              if (ctrl.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Error: ${ctrl.errorMessage}',
                    style: TextStyle(color: Colors.red[400]),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ctrl.isSubmitting ? null : ctrl.updateProfile,
                  child: ctrl.isSubmitting
                      ? const CircularProgressIndicator()
                      : const Text('Save Changes'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: ctrl.cancel,
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
```

### Parent Binding

```dart
// lib/app/modules/user_profile/bindings/user_profile_binding.dart

class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Register parent controller
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(),
    );

    // Register sub-module controllers
    Get.lazyPut<EditController>(() => EditController());
    Get.lazyPut<SettingsController>(() => SettingsController());
    Get.lazyPut<PreferencesController>(() => PreferencesController());
  }
}
```

### Routes Configuration

```dart
// lib/app/routes/app_pages.dart

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.userProfile,
      page: () => const UserProfileView(),
      binding: UserProfileBinding(),
      children: [
        // Nested routes (if using navigation instead of tabs)
        GetPage(
          name: Routes.userProfileEdit,
          page: () => const EditView(),
          binding: BindingsBuilder(() {
            // Edit controller already registered in parent binding
          }),
        ),
        GetPage(
          name: Routes.userProfileSettings,
          page: () => const SettingsView(),
          binding: BindingsBuilder(() {
            // Settings controller already registered in parent binding
          }),
        ),
      ],
    ),
  ];
}

// Routes helper
class Routes {
  static const userProfile = '/user-profile';
  static const userProfileEdit = '$userProfile/edit';
  static const userProfileSettings = '$userProfile/settings';
}
```

---

## Communication Between Modules

### Parent to Child

```dart
// Parent passes data to child via Get.find()
class EditController extends GetxController {
  final UserProfileController _parentController =
      Get.find<UserProfileController>();

  void onInit() {
    // Access parent's data
    print(_parentController.user.name);
  }
}
```

### Child to Parent

```dart
class EditController extends GetxController {
  final UserProfileController _parentController =
      Get.find<UserProfileController>();

  Future<void> updateProfile() async {
    // Update parent after changes
    _parentController.user = updatedUser;
    _parentController.update(); // Notify parent
  }
}
```

### Via Events (Advanced)

```dart
// Define event classes
class UserUpdatedEvent {
  final UserModel user;
  UserUpdatedEvent(this.user);
}

// Emit event from child
class EditController extends GetxController {
  void updateProfile() {
    Get.put(UserUpdatedEvent(user));
  }
}

// Listen in parent
class UserProfileController extends GetxController {
  void onInit() {
    ever(Get.find<UserUpdatedEvent>(), (event) {
      user = event.user;
      update();
    });
  }
}
```

---

## Best Practices

1. **Parent manages shared state** — User data, permissions
2. **Child is self-contained** — Has own form state, validation
3. **Use Get.find()** — Access parent/sibling controllers
4. **Clean up in onClose()** — Unsubscribe from streams
5. **One responsibility per module** — Edit and Settings are separate
6. **Lazy load sub-controllers** — Use Get.lazyPut()

---

See [SKILL.md](../SKILL.md) for complete feature generation workflow.
