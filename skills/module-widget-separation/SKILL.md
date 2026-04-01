---
name: module-widget-separation
description: Use when editing Flutter UI in this repository and a module view file contains extra widget classes. Extract each widget into its own file inside a widgets folder under the same module, then import it back into the view.
---

# Module Widget Separation

For this project, organize Flutter UI modules with these rules:

- Keep the main screen widget in `views/`.
- If a view file contains additional widget classes, extract them into `widgets/` inside the same module.
- Put each widget in its own file.
- Prefer public widget names after extraction.
- You may add a local `widgets.dart` barrel file to simplify imports.

Preferred structure:

```text
lib/app/modules/<module_name>/
  views/
  widgets/
    widget_a.dart
    widget_b.dart
    widgets.dart
```

Apply this rule to new screens and when refactoring existing modules.
