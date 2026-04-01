# GetBuilder Pattern Guide

Use GetBuilder for **simple, stateful** state management where you manually call `update()` to notify listeners.

---

## Overview

**When to use**:
- Simple forms (login, registration)
- Toggle states (dark mode, favorites)
- Single data fetching (load once, display)
- Few state changes

**When NOT to use**:
- Real-time data streaming
- Complex, frequently changing state
- Lists with many items

---

## Basic Example

### Controller

```dart
class LoginController extends GetxController {
  // Mutable state variables
  String email = '';
  String password = '';
  bool isPasswordVisible = false;
  bool isLoading = false;
  String? errorMessage;

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    update(); // Notify listeners
  }

  /// Attempt login
  Future<void> login() async {
    // Validation
    if (email.isEmpty || password.isEmpty) {
      errorMessage = 'Please fill all fields';
      update();
      return;
    }

    try {
      isLoading = true;
      errorMessage = null;
      update(); // Show loading

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Navigate on success
      Get.offAllNamed(Routes.home);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      update(); // Hide loading
    }
  }
}
```

### View

```dart
class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: GetBuilder<LoginController>(
        builder: (ctrl) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Email field
                TextField(
                  onChanged: (val) => ctrl.email = val,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                  ),
                ),
                const SizedBox(height: 16),

                // Password field
                TextField(
                  obscureText: !ctrl.isPasswordVisible,
                  onChanged: (val) => ctrl.password = val,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        ctrl.isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: ctrl.togglePasswordVisibility,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Error message
                if (ctrl.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Error: ${ctrl.errorMessage}',
                      style: TextStyle(color: Colors.red[400]),
                    ),
                  ),

                // Login button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: ctrl.isLoading ? null : ctrl.login,
                    child: ctrl.isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Login'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
```

---

## Multiple State Variables

When managing multiple pieces of state, call `update()` once after all changes:

```dart
class UserSettingsController extends GetxController {
  // Notification preferences
  bool enableEmailNotifications = true;
  bool enablePushNotifications = true;
  String notificationFrequency = 'daily';

  // Display preferences
  bool darkMode = false;
  String fontSize = 'medium';

  Future<void> saveSettings() async {
    try {
      await _settingsService.saveNotificationSettings(
        emailEnabled: enableEmailNotifications,
        pushEnabled: enablePushNotifications,
        frequency: notificationFrequency,
      );
      await _settingsService.saveDisplaySettings(
        darkMode: darkMode,
        fontSize: fontSize,
      );
      
      Get.snackbar('Success', 'Settings saved');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save settings');
    }
  }

  void toggleEmailNotifications() {
    enableEmailNotifications = !enableEmailNotifications;
    update(); // Single update for one change
  }

  void updateMultipleSettings({
    required bool emailEnabled,
    required String frequency,
    required bool isDarkMode,
  }) {
    // Update all at once
    enableEmailNotifications = emailEnabled;
    notificationFrequency = frequency;
    darkMode = isDarkMode;
    update(); // Single update for multiple changes
  }
}
```

---

## List Management

```dart
class TodoListController extends GetxController {
  List<TodoModel> todos = [];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    try {
      isLoading = true;
      todos = await _todoService.getTodos();
    } catch (e) {
      todos = [];
    } finally {
      isLoading = false;
      update();
    }
  }

  void addTodo(TodoModel todo) {
    todos.add(todo);
    update(); // Rebuild GetBuilder
  }

  void removeTodo(String id) {
    todos.removeWhere((t) => t.id == id);
    update();
  }

  void updateTodo(String id, TodoModel updated) {
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      todos[index] = updated;
      update();
    }
  }

  void toggleTodoComplete(String id) {
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      todos[index].isComplete = !todos[index].isComplete;
      update();
    }
  }
}
```

### View with List

```dart
class TodoListView extends GetView<TodoListController> {
  const TodoListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Todos')),
      body: GetBuilder<TodoListController>(
        builder: (ctrl) {
          if (ctrl.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (ctrl.todos.isEmpty) {
            return const Center(child: Text('No todos'));
          }

          return ListView.builder(
            itemCount: ctrl.todos.length,
            itemBuilder: (context, index) {
              final todo = ctrl.todos[index];
              return ListTile(
                title: Text(todo.title),
                trailing: Checkbox(
                  value: todo.isComplete,
                  onChanged: (_) => ctrl.toggleTodoComplete(todo.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addNewTodo(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addNewTodo(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Add Todo'),
        content: TextField(
          onSubmitted: (title) {
            controller.addTodo(TodoModel(title: title));
            Get.back();
          },
        ),
      ),
    );
  }
}
```

---

## Conditional Updates with Tags

Use tags to update specific GetBuilder instances:

```dart
class TaskController extends GetxController {
  List<Task> userTasks = [];
  List<Task> teamTasks = [];

  void addUserTask(Task task) {
    userTasks.add(task);
    update(['user-tasks']); // Only update GetBuilder with tag
  }

  void addTeamTask(Task task) {
    teamTasks.add(task);
    update(['team-tasks']);
  }
}

// View with tags
class TasksView extends GetView<TaskController> {
  const TasksView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // User tasks section
          GetBuilder<TaskController>(
            tag: 'user-tasks', // Only rebuilds when update(['user-tasks'])
            builder: (ctrl) => _buildUserTasksList(ctrl),
          ),

          // Team tasks section
          GetBuilder<TaskController>(
            tag: 'team-tasks', // Only rebuilds when update(['team-tasks'])
            builder: (ctrl) => _buildTeamTasksList(ctrl),
          ),
        ],
      ),
    );
  }

  Widget _buildUserTasksList(TaskController ctrl) {
    return Expanded(
      child: ListView.builder(
        itemCount: ctrl.userTasks.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(ctrl.userTasks[index].title));
        },
      ),
    );
  }

  Widget _buildTeamTasksList(TaskController ctrl) {
    return Expanded(
      child: ListView.builder(
        itemCount: ctrl.teamTasks.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(ctrl.teamTasks[index].title));
        },
      ),
    );
  }
}
```

---

## Best Practices

1. **Update once, not multiple times**:
```dart
// ❌ Bad
void updateUser(String name, String email) {
  user.name = name;
  update();
  user.email = email;
  update(); // Rebuilds twice
}

// ✅ Good
void updateUser(String name, String email) {
  user.name = name;
  user.email = email;
  update(); // Single rebuild
}
```

2. **Use private methods for internal state**:
```dart
// ✅ Good
void _notifyListeners() {
  update();
}

// Called after state change
Future<void> logout() async {
  await _authService.logout();
  _notifyListeners();
}
```

3. **Avoid exposing internal state change logic**:
```dart
// ❌ Bad
controller.email = 'new@email.com';
controller.update();

// ✅ Good
controller.updateEmail('new@email.com');
```

---

See [SKILL.md](../SKILL.md) for when to use GetBuilder vs Obx (reactive pattern).
