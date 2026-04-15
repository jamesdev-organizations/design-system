# Developer Guide — BIZ Design System

## Kiến trúc tổng quan

```
assets/design_tokens/
  tokens.json           ← Designer edits (colors, typography, spacing...)
  components.json       ← Designer edits (button, card, input visual config)

tools/
  generate_tokens.dart  ← Run after designer updates JSON
  figma_sync.dart       ← Sync với Figma Variables API

lib/
  core/
    tokens/
      design_tokens.dart      ← GENERATED — DO NOT EDIT
    theme/
      app_theme.dart           ← FlutterThemeData from tokens
    widgets/
      button/ds_button.dart
      input/ds_input.dart
      card/ds_card.dart
      badge/ds_badge.dart
      avatar/ds_avatar.dart
      bottom_sheet/ds_bottom_sheet.dart
      dialog/ds_dialog.dart
  catalog/
    design_catalog.dart        ← Visual reference screen
  design_system.dart           ← Single barrel export
```

---

## Bước 1: Setup

```bash
flutter pub get
dart run tools/generate_tokens.dart   # Generate Dart từ JSON
flutter run
```

---

## Bước 2: Dùng Design System trong app

```dart
// 1 import duy nhất
import 'package:biz_design_system/design_system.dart';

// Hoặc nếu dùng như package internal:
import '../design_system.dart';
```

### Setup theme trong MaterialApp
```dart
MaterialApp(
  theme:     AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system,
)
```

---

## Workflow khi Designer cập nhật JSON

```
Designer sửa tokens.json
         ↓
Dev chạy: dart run tools/generate_tokens.dart
         ↓
lib/core/tokens/design_tokens.dart được regenerate
         ↓
Hot reload — toàn bộ app cập nhật
```

### Tích hợp vào CI/CD
```yaml
# .github/workflows/design.yml
on:
  push:
    paths:
      - 'assets/design_tokens/**'

jobs:
  generate:
    steps:
      - run: dart run tools/generate_tokens.dart
      - run: git add lib/core/tokens/
      - run: git commit -m "chore: regenerate design tokens"
```

---

## Cách thêm action vào components

Designer tạo UI → Dev thêm logic. Pattern như sau:

### Button
```dart
DSButton(
  label:   'Save',
  variant: DSButtonVariant.filled,
  size:    DSButtonSize.md,
  onPressed: () {
    // DEV: Thêm logic của bạn ở đây
    context.read<FormBloc>().add(SaveEvent());
  },
  isLoading: state.isLoading,   // Show loading spinner
)
```

### Input (Form)
```dart
final _controller = TextEditingController();

DSInput(
  label:      'Email',
  hint:       'your@email.com',
  controller: _controller,              // DEV: controller của bạn
  keyboardType: TextInputType.emailAddress,
  onChanged: (value) {
    // DEV: real-time validation hoặc update state
    context.read<LoginBloc>().add(EmailChanged(value));
  },
  onSubmitted: (value) {
    // DEV: submit khi user nhấn done/return
    FocusScope.of(context).nextFocus();
  },
  validator: (value) {
    // DEV: validation logic — return null nếu hợp lệ
    if (value == null || value.isEmpty) return 'Email is required';
    if (!value.contains('@')) return 'Invalid email';
    return null;
  },
)
```

### Card (Tappable)
```dart
DSCard(
  variant: DSCardVariant.elevated,
  onTap: () {
    // DEV: Navigate hoặc action
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => ProductDetailScreen(id: product.id),
    ));
  },
  child: ProductCardContent(product: product),
)
```

### Bottom Sheet
```dart
// DEV: Gọi từ bất kỳ đâu
DSBottomSheet.show(
  context:  context,
  title:    'Sort & Filter',
  onDismiss: () {
    // DEV: cleanup khi đóng sheet
    _resetTempFilters();
  },
  child: FilterOptionsWidget(
    onApply: (filters) {
      Navigator.pop(context);
      _applyFilters(filters);  // DEV: your logic
    },
  ),
);
```

### Dialog
```dart
final confirmed = await DSDialog.confirm(
  context:      context,
  title:        'Delete account?',
  body:         'This cannot be undone.',
  confirmLabel: 'Delete',
  isDestructive: true,
  icon:          Icons.warning_amber_rounded,
  onConfirm: () {
    // DEV: Called when user taps Confirm
    // Navigator.pop already happened — implement your logic
    context.read<AccountBloc>().add(DeleteAccount());
  },
);

// OR check the return value
if (confirmed == true) {
  _performDelete();
}
```

---

## Token Reference trong code

```dart
// Colors
Container(color: DSColors.brandPrimary)
Text('Hello', style: TextStyle(color: DSColors.textSecondary))

// Typography
Text('Title', style: DSTextStyle.headlineLarge)
Text('Body',  style: DSTextStyle.bodyMedium)

// Spacing
Padding(padding: EdgeInsets.all(DSSpacing.s6))  // 16px
SizedBox(height: DSSpacing.s8)                   // 24px

// Radius
Container(
  decoration: BoxDecoration(
    borderRadius: DSRadius.mdAll,       // BorderRadius
    // or: BorderRadius.circular(DSRadius.md)  // double
  ),
)

// Shadow
Container(
  decoration: BoxDecoration(
    boxShadow: DSShadow.md,
  ),
)

// Duration (animations)
AnimatedContainer(
  duration: DSDuration.normal,   // 200ms
)

// Icon sizes
Icon(Icons.add, size: DSIconSize.md)  // 24px
```

---

## Thêm component mới

1. **Designer** thêm config vào `components.json`:
```json
"myWidget": {
  "background": "{color.brand.primary}",
  "radius":     "{radius.lg}",
  "actions": {
    "onTap": "() => __DEV_ACTION__"
  }
}
```

2. **Dev** tạo widget mới tại `lib/core/widgets/my_widget/ds_my_widget.dart`:
```dart
class DSMyWidget extends StatelessWidget {
  const DSMyWidget({
    super.key,
    required this.child,
    this.onTap,           // DEV ACTION SLOT
  });

  final Widget        child;
  final VoidCallback? onTap;   // DEV fills this

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color:        DSColors.brandPrimary,  // from tokens
          borderRadius: DSRadius.lgAll,
        ),
        child: child,
      ),
    );
  }
}
```

3. Export qua `lib/design_system.dart`:
```dart
export 'core/widgets/my_widget/ds_my_widget.dart';
```

4. Thêm vào catalog `lib/catalog/design_catalog.dart` để designer verify.

---

## Figma Sync Setup

```bash
# Lấy từ Figma Settings > Account > Access tokens
export FIGMA_TOKEN="figd_xxxxxxxxxxxxx"

# Lấy từ URL: figma.com/file/{FILE_ID}/filename
export FIGMA_FILE_ID="AbCdEfGhIjKl"

# Pull từ Figma về
dart run tools/figma_sync.dart pull

# Xem diff
dart run tools/figma_sync.dart diff

# Push lên Figma
dart run tools/figma_sync.dart push
```

### Figma MCP với Claude Code
Nếu cài Figma MCP server (`@figma/mcp-server`), Claude Code có thể:
- Đọc trực tiếp Figma file và extract tokens
- So sánh Figma design với Flutter implementation
- Tự động chạy generate_tokens sau khi sync

Config trong `.claude/settings.json`:
```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@figma/mcp-server"],
      "env": {
        "FIGMA_ACCESS_TOKEN": "figd_xxxx"
      }
    }
  }
}
```

Sau đó trong Claude Code có thể nói:
> "Lấy color tokens từ Figma file [URL] và sync vào tokens.json"

---

## Catalog Screen

Khi cần verify design, chạy app và màn hình đầu tiên là catalog.  
Trong production app, thêm catalog vào debug drawer:

```dart
// Trong debug drawer hoặc dev menu
ListTile(
  title: const Text('Design System Catalog'),
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const DesignCatalog()),
  ),
),
```

---

## Naming conventions

| Loại | Pattern | Ví dụ |
|------|---------|-------|
| Widget | `DS` prefix + PascalCase | `DSButton`, `DSCard` |
| Enum | `DS` prefix + PascalCase | `DSButtonVariant.filled` |
| Token class | `DS` prefix | `DSColors`, `DSTextStyle` |
| Token value | camelCase | `DSColors.brandPrimary` |
| File | snake_case | `ds_button.dart` |

---

## Lint / Format

```bash
dart format lib/
dart analyze lib/
flutter test
```
