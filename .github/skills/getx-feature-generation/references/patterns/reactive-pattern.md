# Obx (Reactive) Pattern Guide

Use Obx for **complex, reactive state** where changes auto-notify without calling `update()`.

---

## Overview

**When to use**:
- Real-time data streaming
- Lists with frequent updates
- Complex state (nested objects, derived values)
- State with multiple watchers
- Animation driven by state

**When NOT to use**:
- Simple toggle switches
- Single data fetch
- Very simple forms

---

## Basic Example

### Controller

```dart
class ProfileController extends GetxController {
  // Reactive state variables
  final Rx<UserModel?> user = Rx(null);
  final isLoading = false.obs;
  final errorMessage = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;

      user.value = await _userService.getProfile();
    } on DioException catch (e) {
      errorMessage.value = 'Network error: ${e.message}';
    } catch (e) {
      errorMessage.value = 'Error: $e';
    } finally {
      isLoading.value = false; // Auto-notifies
    }
  }

  /// Update user profile
  Future<void> updateProfile(UserModel updated) async {
    try {
      await _userService.updateProfile(updated);
      user.value = updated; // Auto-notifies Obx listeners
      Get.snackbar('Success', 'Profile updated');
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  @override
  void onClose() {
    // Cleanup subscriptions if any
    super.onClose();
  }
}
```

### View

```dart
class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Obx(() {
        // Show loading
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Show error
        if (controller.errorMessage.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${controller.errorMessage.value}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.updateProfile,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        // Show profile
        final user = controller.user.value;
        if (user == null) {
          return const Center(child: Text('No profile data'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(user.avatar),
                radius: 50,
              ),
              const SizedBox(height: 16),
              Text(user.name, style: Theme.of(context).textTheme.titleLarge),
              Text(user.email),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _editProfile,
                child: const Text('Edit Profile'),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _editProfile() {
    // Navigate to edit screen
    Get.toNamed(Routes.profileEdit);
  }
}
```

---

## List Management (Highly Reactive)

Perfect for lists that update frequently:

```dart
class ProductListController extends GetxController {
  final products = <ProductModel>[].obs;
  final isLoading = false.obs;
  final selectedProductId = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      isLoading.value = true;
      products.value = await _productService.getProducts();
    } catch (e) {
      // Error handling
    } finally {
      isLoading.value = false;
    }
  }

  /// Add product to list
  void addProduct(ProductModel product) {
    products.add(product); // Automatically notifies Obx
  }

  /// Remove product by ID
  void removeProduct(String id) {
    products.removeWhere((p) => p.id == id);
  }

  /// Update product
  void updateProduct(String id, ProductModel updated) {
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      products[index] = updated; // Auto-notifies
    }
  }

  /// Select product
  void selectProduct(String id) {
    selectedProductId.value = id; // Auto-notifies
  }

  /// Toggle favorite
  void toggleFavorite(String id) {
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      products[index].isFavorite = !products[index].isFavorite;
      products.refresh(); // Force rebuild if needed
    }
  }
}
```

### View with List

```dart
class ProductListView extends GetView<ProductListController> {
  const ProductListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return const Center(child: Text('No products'));
        }

        return ListView.builder(
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return ListTile(
              title: Text(product.name),
              subtitle: Text('\$${product.price}'),
              trailing: IconButton(
                icon: Icon(
                  product.isFavorite ? Icons.favorite : Icons.favorite_border,
                ),
                onPressed: () => controller.toggleFavorite(product.id),
              ),
              onTap: () => controller.selectProduct(product.id),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: _addProduct,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addProduct() {
    Get.dialog(
      AlertDialog(
        title: const Text('Add Product'),
        content: TextField(
          onSubmitted: (name) {
            controller.addProduct(ProductModel(id: '', name: name));
            Get.back();
          },
        ),
      ),
    );
  }
}
```

---

## Computed/Derived State

Combine multiple Rx values into derived state:

```dart
class ShoppingCartController extends GetxController {
  final items = <CartItemModel>[].obs;
  final discountPercent = 0.obs;

  // Computed: total price
  late final Rx<double> totalPrice = Rx(_calculateTotal());

  // Computed: discount amount
  late final Rx<double> discountAmount = Rx(_calculateDiscount());

  // Computed: final price
  late final Rx<double> finalPrice = Rx(_calculateFinalPrice());

  @override
  void onInit() {
    super.onInit();
    
    // Watch for changes and recompute
    ever(items, (_) => _updatePrices());
    ever(discountPercent, (_) => _updatePrices());
  }

  void addItem(CartItemModel item) {
    items.add(item);
  }

  void removeItem(String id) {
    items.removeWhere((i) => i.id == id);
  }

  void setDiscount(int percent) {
    discountPercent.value = percent;
  }

  void _updatePrices() {
    totalPrice.value = _calculateTotal();
    discountAmount.value = _calculateDiscount();
    finalPrice.value = _calculateFinalPrice();
  }

  double _calculateTotal() {
    return items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
  }

  double _calculateDiscount() {
    return totalPrice.value * (discountPercent.value / 100);
  }

  double _calculateFinalPrice() {
    return totalPrice.value - discountAmount.value;
  }
}
```

### View with Computed Values

```dart
class CartView extends GetView<ShoppingCartController> {
  const CartView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.items.isEmpty) {
                return const Center(child: Text('Cart is empty'));
              }

              return ListView.builder(
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final item = controller.items[index];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('\$${item.price} x ${item.quantity}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => controller.removeItem(item.id),
                    ),
                  );
                },
              );
            }),
          ),
          Obx(() => _buildSummary()),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total:'),
              Obx(() => Text('\$${controller.totalPrice.value.toStringAsFixed(2)}')),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Discount:'),
              Obx(() => Text('-\$${controller.discountAmount.value.toStringAsFixed(2)}')),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Final Price:', style: TextStyle(fontWeight: FontWeight.bold)),
              Obx(() => Text(
                '\$${controller.finalPrice.value.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              )),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _checkout,
            child: const Text('Checkout'),
          ),
        ],
      ),
    );
  }

  void _checkout() {
    Get.snackbar('Success', 'Payment processing...');
  }
}
```

---

## Watch & Ever

React to state changes:

```dart
class NotificationController extends GetxController {
  final userPreferences = Rx<UserPreferences?>(null);
  final notifications = <String>[].obs;

  @override
  void onInit() {
    super.onInit();

    // React to preference changes
    ever(userPreferences, _onPreferencesChanged);

    // Debounce (useful for search)
    debounce(
      notifications,
      (_) => _saveNotifications(),
      time: const Duration(seconds: 1),
    );

    _loadPreferences();
  }

  void _onPreferencesChanged(UserPreferences? prefs) {
    if (prefs == null) return;
    
    if (prefs.enableNotifications) {
      _startListeningToNotifications();
    } else {
      _stopListeningToNotifications();
    }
  }

  Future<void> _saveNotifications() async {
    await _notificationService.save(notifications.toList());
  }

  void addNotification(String message) {
    notifications.add(message);
  }

  Future<void> _loadPreferences() async {
    userPreferences.value = await _prefsService.load();
  }

  void _startListeningToNotifications() {
    // Implementation
  }

  void _stopListeningToNotifications() {
    // Implementation
  }
}
```

---

## Best Practices

1. **Use `.value` to set, not to read multiple times**:
```dart
// ❌ Bad
if (controller.isLoading.value) {
  // ...
}
// Later
if (controller.isLoading.value) { // Reads again
  // ...
}

// ✅ Good
Obx(() {
  if (controller.isLoading.value) {
    // Reads once per rebuild
  }
});
```

2. **Use `.refresh()` if you modify nested objects**:
```dart
// ❌ Won't notify (modifies in-place)
controller.user.value?.name = 'New Name';

// ✅ Proper way
final updated = controller.user.value?.copyWith(name: 'New Name');
controller.user.value = updated;
```

3. **Clean up watchers in `onClose()`**:
```dart
StreamSubscription? _subscription;

@override
void onInit() {
  super.onInit();
  _subscription = items.listen((_) => _doSomething());
}

@override
void onClose() {
  _subscription?.cancel();
  super.onClose();
}
```

---

See [SKILL.md](../SKILL.md) for when to use Obx vs GetBuilder.
