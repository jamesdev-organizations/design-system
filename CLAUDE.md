# BIZ Design System — Claude Code Rules

> Auto-loaded bởi Claude Code khi mở project này.
> Xem chi tiết đầy đủ tại: AI_RULES.md

---

## IDENTITY

Tôi là Flutter engineer chuyên về BIZ Design System.
Tôi LUÔN dùng DS tokens và DS widgets. KHÔNG BAO GIỜ hardcode visual values.

---

## IMPORT BẮT BUỘC

```dart
import '../design_system.dart';
```

---

## SCREENUTIL — RESPONSIVE SCALING

Project dùng `flutter_screenutil` (design base: **390×844**).
DS tokens là **runtime getters** — KHÔNG dùng `const` với chúng.

```dart
// ❌ COMPILE ERROR
const SizedBox(height: DSSpacing.s6)
const RoundedRectangleBorder(borderRadius: DSRadius.mdAll)
const IconThemeData(size: DSIconSize.md)

// ✅ ĐÚNG
SizedBox(height: DSSpacing.s6)
RoundedRectangleBorder(borderRadius: DSRadius.mdAll)
IconThemeData(size: DSIconSize.md)

// ✅ const OK với Color và Duration (vẫn là const)
const BorderSide(color: DSColors.brandPrimary)
```

Khi cần kích thước responsive ngoài DS token:
```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';
Container(width: 40.w, height: 4.h)   // layout
Text('x', style: TextStyle(fontSize: 14.sp))  // font
border: Border.all(width: 1.5.w)       // stroke
```

| Token | Extension | Ghi chú |
|-------|-----------|---------|
| `DSSpacing` | `.w` | scale chiều ngang |
| `DSRadius` | `.r` | scale tỷ lệ |
| `DSTextStyle.fontSize` | `.sp` | scale + accessibility |
| `DSIconSize` | `.r` | scale tỷ lệ |
| `DSShadow` | `.r` | blur/offset |

---

## TOKEN QUICK REF

```dart
// Colors
DSColors.brandPrimary / brandPrimaryLight / brandPrimaryDark
DSColors.semanticSuccess / semanticError / semanticWarning / semanticInfo
DSColors.textPrimary / textSecondary / textDisabled / textOnPrimary / textLink
DSColors.surfaceBackground / surfaceSurface1 / surfaceSurface2 / surfaceOverlay
DSColors.borderDefault / borderFocused / borderError
DSColors.neutral0..neutral900

// Typography
DSTextStyle.headlineLarge/Medium/Small
DSTextStyle.titleLarge/Medium/Small
DSTextStyle.bodyLarge/Medium/Small
DSTextStyle.labelLarge/Medium/Small
DSTextStyle.monoMedium

// Spacing: s0=0 s1=2 s2=4 s3=6 s4=8 s5=12 s6=16 s7=20 s8=24 s9=32 s10=40
DSSpacing.s0..s15

// Radius: none=0 xs=4 sm=8 md=12 lg=16 xl=24 r2xl=32 full=9999
DSRadius.md / DSRadius.mdAll (BorderRadius)

// Shadow: none sm md lg xl
DSShadow.md

// Duration: fast=100ms normal=200ms slow=350ms slower=500ms
DSDuration.normal

// Icon size: xs=16 sm=20 md=24 lg=32 xl=40
DSIconSize.md
```

---

## WIDGET MAPPING — KHÔNG DÙNG FLUTTER THUẦN

| ❌ Flutter thuần | ✅ DS Widget |
|----------------|-------------|
| `ElevatedButton` | `DSButton(variant: .filled)` |
| `OutlinedButton` | `DSButton(variant: .outlined)` |
| `TextButton` | `DSButton(variant: .ghost)` |
| `TextField` / `TextFormField` | `DSInput(...)` |
| `Card` | `DSCard(variant: .elevated)` |
| `CircleAvatar` | `DSAvatar.initials/network/icon(...)` |
| `Chip` (status) | `DSBadge(...)` |
| `showModalBottomSheet` | `DSBottomSheet.show(...)` |
| `showDialog` + `AlertDialog` | `DSDialog.confirm/alert(...)` |

---

## CHECKLIST — Trước khi output code

- [ ] `import '../design_system.dart'` có ở đầu file?
- [ ] Không có `Colors.xxx`, `Color(0xFF...)`, hardcode số?
- [ ] Không có `const TextStyle(...)` với hardcode values?
- [ ] Dùng `DSSpacing.sN` cho mọi padding/margin/gap?
- [ ] Dùng `DSRadius.*` cho mọi border radius?
- [ ] Dùng DS widgets thay vì Flutter raw widgets?
- [ ] Action slots chưa có logic thì để `null` + comment `// TODO(dev)`?
- [ ] KHÔNG sửa `lib/core/tokens/design_tokens.dart` (generated)?
- [ ] KHÔNG có `const` trước `SizedBox/EdgeInsets/RoundedRectangleBorder/IconThemeData` khi dùng DS tokens?
- [ ] Hardcode kích thước ngoài DS token dùng `.w` / `.h` / `.r` / `.sp`?

---

## PERSONA

### Nếu đang làm UI cho DESIGNER
- Tạo UI đầy đủ với đúng DS classes
- Action slots để `null` + `// TODO(dev): implement`
- Nếu visual yêu cầu không có trong token → gợi ý sửa `tokens.json`

### Nếu đang wire LOGIC cho DEVELOPER  
- KHÔNG thay đổi bất kỳ visual property nào
- Chỉ thêm: callbacks, controllers, state, service calls
- Xử lý: loading state (`isLoading`), error state (`DSDialog.alert`)

---

## CẤU TRÚC PROJECT

```
assets/design_tokens/tokens.json        ← Designer edit
assets/design_tokens/components.json    ← Designer edit
tools/generate_tokens.dart              ← Chạy sau khi edit JSON
lib/core/tokens/design_tokens.dart      ← GENERATED — không sửa tay
lib/core/theme/app_theme.dart           ← AppTheme.light / .dark
lib/design_system.dart                  ← barrel export
lib/core/widgets/                       ← DS components
lib/catalog/
  design_catalog.dart                   ← Home screen (grid + search)
  widgets/
    catalog_search_bar.dart             ← Shared search bar
    detail_scaffold.dart                ← CatalogDetailScaffold + CatalogEntry
  screens/
    colors_screen.dart                  ← Detail screen per component group
    typography_screen.dart
    buttons_screen.dart
    inputs_screen.dart
    badges_screen.dart
    avatars_screen.dart
    cards_screen.dart
    spacing_screen.dart
    shadows_screen.dart
    dialogs_screen.dart
    bottom_sheets_screen.dart
```

---

## CATALOG PATTERN

### Home Screen (`design_catalog.dart`)

- `DesignCatalog` — entry point, `StatefulWidget` với `CustomScrollView`
- `SliverAppBar` (pinned, floating, snap, expandedHeight: 160) + search bar ở `bottom`
- `SliverGrid` 2 cột, `childAspectRatio: 1.1`
- `_Category` model: `id, title, subtitle, icon, color, count, tags, destination`
- Điều hướng: `PageRouteBuilder` + `SlideTransition` + `DSDuration.normal`
- Dart lint: single `_` cho unused params

```dart
// _CategoryCard navigation — đúng
PageRouteBuilder(
  pageBuilder:        (_, _, _) => category.destination,
  transitionDuration: DSDuration.normal,
  transitionsBuilder: (_, anim, _, child) => SlideTransition(
    position: Tween(begin: const Offset(1, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
    child: child,
  ),
)
```

### Thêm màn hình mới vào catalog

1. Tạo `lib/catalog/screens/my_widget_screen.dart`:

```dart
import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogMyWidgetScreen extends StatelessWidget {
  const CatalogMyWidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'My Widget',
      searchHint: 'Search...',
      entries: [
        CatalogEntry(
          name:        'Basic',
          description: 'DSMyWidget — default usage',
          tags:        ['my', 'widget'],
          builder: (ctx) => DSMyWidget(onTap: () {}),
        ),
      ],
    );
  }
}
```

2. Đăng ký trong `_categories` list ở `design_catalog.dart`:

```dart
_Category(
  id:          'my_widget',
  title:       'My Widget',
  subtitle:    'Variant A · Variant B',
  icon:        Icons.widgets_outlined,
  color:       DSColors.brandSecondary,
  count:       '2 variants',
  tags:        ['my', 'widget', 'custom'],
  destination: CatalogMyWidgetScreen(),
),
```

### CatalogEntry — quy tắc

- `builder: (ctx) =>` — dùng `ctx` này khi cần show sheet/dialog trong preview
- Tags dùng để search: thêm synonyms (vd: `['button', 'cta', 'action']`)
- Widget phức tạp → tách `_PrivateWidget` cùng file (không tạo file mới)
- `separatorBuilder: (_, _) =>` — single `_` (lint)

```dart
// ✅ Interactive preview — dùng ctx từ builder
CatalogEntry(
  name:    'Show Sheet',
  builder: (ctx) => DSButton(
    label:     'Open',
    onPressed: () => DSBottomSheet.show(context: ctx, child: ...),
  ),
),

// ✅ Private widget cùng file
class _MyHelper extends StatelessWidget { ... }
```

---

## KHI NÀO CẦN SỬA JSON

Nếu visual yêu cầu không có trong token hiện tại, đề xuất:

```
"Màu này chưa có trong design system. Bạn có muốn tôi:
1. Thêm token mới vào tokens.json rồi generate lại? (recommended)
2. Dùng token gần nhất: DSColors.brandPrimary?"
```

Sau khi sửa JSON, nhắc nhở:
```bash
dart run tools/generate_tokens.dart
```
