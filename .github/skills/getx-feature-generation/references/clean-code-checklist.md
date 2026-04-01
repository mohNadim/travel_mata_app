# Clean Code Checklist

Use this checklist when implementing new GetX features. All items should be verified before marking a feature complete.

## Naming & Conventions

- [ ] **File names**: snake_case (`user_profile_controller.dart`, `user_profile_view.dart`)
- [ ] **Class names**: PascalCase (`UserProfileController`, `UserProfileView`)
- [ ] **Variables**: camelCase (`userName`, `isLoading`, `errorMessage`)
- [ ] **Constants**: camelCase (`defaultTimeout`, `maxRetries`)
- [ ] **Methods**: camelCase (`loadUserProfile()`, `updateUser()`)
- [ ] **Enums**: PascalCase (`UserStatus`, `PaymentMethod`)
- [ ] **Folder structure**: Follows `lib/app/modules/feature_name/{bindings,controllers,views}`
- [ ] **No abbreviations**: Use `user` not `u`, `isLoading` not `load`

---

## Separation of Concerns

### Controller (Business Logic)
- [ ] Does NOT import widgets (no `import 'package:flutter/material.dart'`)
- [ ] Handles all business logic, state management, and data fetching
- [ ] Communicates with services only, not directly with APIs
- [ ] Updates state through `update()` (GetBuilder) or `Rx` (Obx)
- [ ] No UI-specific logic (colors, navigation, formatting)

### View (Presentation)
- [ ] Does NOT contain business logic
- [ ] Calls controller methods for actions (not duplicate logic)
- [ ] Uses GetBuilder or Obx to observe state changes
- [ ] Displays `controller.errorMessage` for errors
- [ ] Displays `controller.isLoading` with loading widget
- [ ] No direct API calls or service access

### Service (Data & Business Rules)
- [ ] Handles only data operations (API calls, database, external services)
- [ ] Returns typed models, not Dynamic/Map
- [ ] Throws exceptions on errors (controller handles them)
- [ ] Has no Flutter/UI dependencies
- [ ] Can be mocked easily for testing

### Binding (Dependency Injection)
- [ ] All controller dependencies declared here
- [ ] Uses `Get.lazyPut()` for controllers
- [ ] Services registered OR assumed to be registered globally
- [ ] No business logic in binding — only registration

---

## SOLID Principles

### S - Single Responsibility
- [ ] Each class has ONE reason to change
- [ ] Controller handles feature state, not validation or formatting
- [ ] Service handles data, not UI or business rules
- [ ] No 500+ line files (break into smaller pieces)

### O - Open/Closed
- [ ] Easy to extend without modifying existing code
- [ ] Use abstract classes or interfaces for contracts
- [ ] If adding new payment type, extend, don't modify existing service

### L - Liskov Substitution
- [ ] Subtypes can replace parent types without breaking code
- [ ] If service extends base service, it can be used interchangeably
- [ ] Don't override methods in a way that changes behavior

### I - Interface Segregation
- [ ] Classes implement only methods they need
- [ ] Don't force controllers to depend on unused service methods
- [ ] Create specific interfaces, not bloated ones

### D - Dependency Inversion
- [ ] Classes depend on abstractions, not concrete implementations
- [ ] Controller depends on `UserService` interface, not specific API client
- [ ] Use `Get.find<Service>()` with type, not instance creation

---

## Error Handling

- [ ] **Try-catch blocks**: All service calls wrapped in try-catch
- [ ] **Specific exceptions**: Catch `DioException`, `TimeoutException` separately
- [ ] **Meaningful messages**: Error messages explain what failed and why
- [ ] **User feedback**: `controller.errorMessage` displayed in UI
- [ ] **Logging**: Log errors with stack traces for debugging
- [ ] **Fail gracefully**: App doesn't crash on network or parsing errors
- [ ] **Retry logic**: Implement retry for transient failures (network)

```dart
try {
  data = await _service.fetch();
  errorMessage = null;
} on DioException catch (e) {
  errorMessage = 'Network error: ${e.message}';
} on FormatException catch (e) {
  errorMessage = 'Invalid data format: $e';
} catch (e) {
  errorMessage = 'Unexpected error: $e';
} finally {
  isLoading = false;
}
```

---

## Documentation & Comments

- [ ] **Public methods**: Have doc comments (`/// ...`)
- [ ] **Complex logic**: Inline comments explain WHY, not WHAT
- [ ] **Endpoints**: Comments document API endpoints and required parameters
- [ ] **State variables**: Documented in controller (purpose and initial state)
- [ ] **Edge cases**: Comment on unusual behavior or tricky logic
- [ ] **TODO/FIXME**: Used sparingly for known issues, always with context

```dart
/// Loads user profile from API
/// 
/// Returns the [UserModel] with user details.
/// Throws [TimeoutException] if request takes > 30s
/// Throws [DioException] if server returns error
Future<UserModel> loadUserProfile() async {
  // ...
}
```

---

## State Management (GetBuilder vs Obx)

### GetBuilder Pattern
- [ ] Controller has mutable variables (not `Rx`)
- [ ] Controller calls `update()` to notify listeners after state change
- [ ] View wrapped in `GetBuilder<ControllerType>`
- [ ] Efficient for simple, non-reactive state

### Obx Pattern (Reactive)
- [ ] State variables are `Rx<T>` or `.obs`
- [ ] No need to call `update()` — changes automatic
- [ ] View uses `Obx(() { ... })` to observer changes
- [ ] Better for complex, dynamic state
- [ ] More performant for large lists and complex widgets

**Choose based on**:
- Simple form? Use GetBuilder
- List with many items changing? Use Obx
- Real-time data streaming? Use Obx

```dart
// GetBuilder
final userName = 'John';  // Mutable
void updateName(String name) {
  userName = name;
  update(); // Notify
}

// Obx
final userName = 'John'.obs;  // Observable
void updateName(String name) {
  userName.value = name; // Auto-notify
}
```

---

## Dependency Injection

- [ ] **Binding registered**: Route has binding that registers controller
- [ ] **Services registered**: Global services registered in `main()` or main binding
- [ ] **Get.find() used correctly**: `Get.find<Service>()` not `Get.find()` (specify type)
- [ ] **No circular dependencies**: A → B → C, never A → B → A
- [ ] **Lazy loading**: Controllers use `Get.lazyPut()` (created when first used)
- [ ] **Testing friendly**: Services mockable in tests via binding override

---

## Testing Readiness

- [ ] **Mock available**: Service has abstract class that can be mocked
- [ ] **No static methods**: Static calls can't be mocked; use instances
- [ ] **No DateTime.now()**: Inject time provider instead
- [ ] **No Random()**: Inject randomness for deterministic tests
- [ ] **Async methods return Future**: Support mocking with MockFuture
- [ ] **No platform channels**: Abstract platform calls for testing

---

## Performance

- [ ] **No rebuild all**: GetBuilder/Obx rebuilds only affected widgets
- [ ] **Const constructors**: Use `const` for unchanging widgets
- [ ] **Lazy loading**: Heavy operations deferred until needed
- [ ] **No memory leaks**: Subscriptions disposed in `onClose()`
- [ ] **Images cached**: Use image caching for network images
- [ ] **Lists are virtualized**: Long lists use `ListView.builder`

---

## Final Checks

- [ ] Code follows project style (`flutter analyze` passes)
- [ ] No warnings in IDE (red squiggles resolved)
- [ ] Feature works on iPhone AND Android screen sizes
- [ ] Feature works in both light AND dark themes
- [ ] Error states handled and tested
- [ ] Empty states displayed (no data, loading failed)
- [ ] Loading indicator shown while fetching
- [ ] Buttons disabled during loading (no double-tap)
