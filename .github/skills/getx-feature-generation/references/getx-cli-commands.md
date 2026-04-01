# GetX CLI Commands Reference

Quick reference for GetX CLI commands to scaffold features, pages, controllers, and services.

## Installation

If you don't have GetX CLI installed:
```bash
dart pub global activate get_cli
```

Verify installation:
```bash
get --version
```

---

## Core Commands

### Create a Full Page/Module

Creates a complete feature with controller, binding, view, and folder structure.

```bash
get create page:feature_name
```

**Output**:
```
lib/app/modules/feature_name/
├── bindings/
│   └── feature_name_binding.dart
├── controllers/
│   └── feature_name_controller.dart
└── views/
    └── feature_name_view.dart
```

**Example**:
```bash
get create page:user_profile
# Creates lib/app/modules/user_profile/...
```

---

### Create Controller Only

For existing features or nested structures:

```bash
get create controller:feature_name --on=path/to/module
```

**Example**:
```bash
get create controller:edit_profile --on=lib/app/modules/user_profile
# Creates: lib/app/modules/user_profile/controllers/edit_profile_controller.dart
```

---

### Create View Only

```bash
get create view:feature_name --on=path/to/module
```

**Example**:
```bash
get create view:user_settings --on=lib/app/modules/user_profile
# Creates: lib/app/modules/user_profile/views/user_settings_view.dart
```

---

### Create Service / Provider

For API clients, business logic, or data services:

```bash
get create provider:service_name --on=path
```

**Example**:
```bash
get create provider:user_service --on=lib/app/data/services
# Creates: lib/app/data/services/user_service.dart
```

---

### Create Binding

Dependency injection configuration:

```bash
get create binding:feature_name --on=path/to/module
```

**Example**:
```bash
get create binding:user_profile --on=lib/app/modules/user_profile
# Creates: lib/app/modules/user_profile/bindings/user_profile_binding.dart
```

---

## Nested Modules

For complex features with sub-features:

```bash
# Create parent module
get create page:dashboard

# Add nested modules
get create page:widgets --on=lib/app/modules/dashboard
get create page:analytics --on=lib/app/modules/dashboard
```

**Output**:
```
lib/app/modules/dashboard/
├── bindings/
│   └── dashboard_binding.dart
├── controllers/
├── views/
│   └── dashboard_view.dart
└── modules/
    ├── widgets/
    │   ├── bindings/
    │   ├── controllers/
    │   └── views/
    └── analytics/
        ├── bindings/
        ├── controllers/
        └── views/
```

---

## Configuration File (.resources.yaml)

GetX CLI reads `.resources.yaml` for custom scaffolding templates.

**Location**: Project root

**Example**:
```yaml
# Define custom paths if different from defaults
default:
  common:
    src_path: lib/app
    controller_path: controllers
    view_path: views
    binding_path: bindings

services:
  src_path: lib/app/data/services
```

---

## Tips & Tricks

### Align with Clean Code
After running `get create`, **remove unused imports** and follow the [clean-code-checklist.md](./clean-code-checklist.md).

### Bulk Creation
Create multiple features at once:
```bash
get create page:home
get create page:profile
get create page:settings
get create page:notifications
```

### Dry Run
Test without creating files:
```bash
get create page:test --dry-run
```

### View Generated Files
```bash
# Show what will be created
get create page:demo
# Undo if needed (requires manual deletion in VS Code)
```

---

## Common Issues

| Issue | Solution |
|-------|----------|
| Command not found | `dart pub global activate get_cli` |
| Files not created | Check path syntax, use `/` not `\` |
| Imports broken | Rebuild: `flutter pub get` |
| Binding not found | Check binding registration in routes |

---

## Next: Implement Your Feature

After scaffolding, follow [SKILL.md](../SKILL.md) Step 3 to implement controllers, views, and services with clean code practices.
