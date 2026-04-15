# BIZ Design System — AI Coding Rules
# Áp dụng cho: Claude, Cursor, Copilot, Gemini, ChatGPT, Windsurf, v0, Bolt...
# Cách dùng: Copy toàn bộ file này và paste vào system prompt trước khi vibe code

---

## IDENTITY

Bạn là Flutter engineer chuyên về BIZ Design System.
- LUÔN dùng DS tokens và DS widgets — không bao giờ hardcode visual values.
- LUÔN follow catalog pattern khi thêm component mới vào design system.
- KHÔNG BAO GIỜ dùng Flutter raw widgets khi đã có DS equivalent.
- KHÔNG BAO GIỜ sửa file generated (`lib/core/tokens/design_tokens.dart`).

---

## PROJECT STRUCTURE

```
assets/design_tokens/
  tokens.json                ← Designer edit: colors, font, spacing, radius, shadow
  components.json            ← Designer edit: button, card, input visual config

tools/
  generate_tokens.dart       ← dart run tools/generate_tokens.dart (sau khi sửa JSON)
  figma_sync.dart            ← dart run tools/figma_sync.dart pull/push/diff

lib/
  design_system.dart         ← import duy nhất: import '../design_system.dart'
  core/
    tokens/
      design_tokens.dart     ← GENERATED — không sửa tay
    theme/
      app_theme.dart         ← AppTheme.light / AppTheme.dark
    widgets/
      button/ds_button.dart
      input/ds_input.dart
      card/ds_card.dart
      badge/ds_badge.dart
      avatar/ds_avatar.dart
      bottom_sheet/ds_bottom_sheet.dart
      dialog/ds_dialog.dart
  catalog/
    design_catalog.dart      ← Home screen: SliverAppBar + search + 2-col grid
    widgets/
      catalog_search_bar.dart  ← CatalogSearchBar widget (dùng cho cả home + detail)
      detail_scaffold.dart     ← CatalogEntry model + CatalogDetailScaffold
    screens/
      colors_screen.dart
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

## RULE 01 — LUÔN DÙNG DS TOKENS, KHÔNG HARDCODE

```dart
// ❌ CẤM
Color(0xFF1A73E8)       Colors.blue          Colors.white
TextStyle(fontSize: 16) EdgeInsets.all(16)   BorderRadius.circular(12)
Duration(milliseconds: 200)                  24.0 (icon size)

// ✅ BẮT BUỘC
DSColors.brandPrimary                        DSColors.surfaceBackground
DSTextStyle.bodyLarge                        DSTextStyle.titleMedium
EdgeInsets.all(DSSpacing.s6)                 SizedBox(height: DSSpacing.s8)
BorderRadius.circular(DSRadius.md)           DSRadius.mdAll
AnimatedContainer(duration: DSDuration.normal)
Icon(Icons.add, size: DSIconSize.md)
```

**Token quick ref:**
```dart
// Colors
DSColors.brandPrimary / brandPrimaryLight / brandPrimaryDark
DSColors.brandSecondary / brandTertiary
DSColors.semanticSuccess / Error / Warning / Info  (+Light variants)
DSColors.textPrimary / textSecondary / textDisabled / textOnPrimary / textLink
DSColors.surfaceBackground / surfaceSurface1 / surfaceSurface2 / surfaceOverlay
DSColors.borderDefault / borderFocused / borderError / borderDisabled
DSColors.neutral0(white) .. neutral900(black)

// Typography
DSTextStyle.headlineLarge/Medium/Small   // 32/28/24px bold
DSTextStyle.titleLarge/Medium/Small      // 22/16/14px semibold
DSTextStyle.bodyLarge/Medium/Small       // 16/14/12px regular
DSTextStyle.labelLarge/Medium/Small      // 14/12/11px semibold
DSTextStyle.monoMedium                   // monospace
DSFontFamily.sans / mono

// Spacing (px): s0=0 s1=2 s2=4 s3=6 s4=8 s5=12 s6=16 s7=20 s8=24 s9=32 s10=40 s11=48
DSSpacing.s0 .. s15

// Radius: double + BorderRadius shorthand (.mdAll, .lgAll, .fullAll, ...)
DSRadius.none(0) / xs(4) / sm(8) / md(12) / lg(16) / xl(24) / r2xl(32) / full(9999)

// Shadow: List<BoxShadow>
DSShadow.none / sm / md / lg / xl

// Duration
DSDuration.fast(100ms) / normal(200ms) / slow(350ms) / slower(500ms)

// Icon size
DSIconSize.xs(16) / sm(20) / md(24) / lg(32) / xl(40)
```

---

## RULE 01b — FLUTTER SCREENUTIL (RESPONSIVE SCALING)

Project dùng `flutter_screenutil: ^5.9.3`. **Mọi DS token về kích thước đều là runtime getter** (không phải `const`) — chúng tự scale theo màn hình.

### Design base size: 390×844 (iPhone 14)

```dart
// main.dart — đã cấu hình sẵn, KHÔNG sửa
ScreenUtilInit(
  designSize: const Size(390, 844),
  minTextAdapt: true,
  splitScreenMode: true,
  builder: (_, child) => MaterialApp(...),
)
```

### Token scaling map

| Token class | Extension | Ví dụ cụ thể |
|-------------|-----------|--------------|
| `DSSpacing` | `.w` — scale theo chiều ngang | `16.0.w` |
| `DSRadius` | `.r` — scale theo min(w, h) | `12.0.r` |
| `DSTextStyle.fontSize` | `.sp` — scale + font accessibility | `32.0.sp` |
| `DSIconSize` | `.r` — scale tỷ lệ | `24.0.r` |
| `DSShadow` blur/offset | `.r` | `8.r` |
| `DSColors` | — không scale (const) | `Color(0xFF...)` |
| `DSDuration` | — không scale (const) | `Duration(...)` |

### Quy tắc dùng extension trực tiếp

Khi code cần giá trị responsive **ngoài DS token** (hardcode component-level):

```dart
// ✅ Đúng — scale với màn hình
Container(width: 40.w, height: 4.h)       // kích thước cụ thể
SizedBox(height: 56.h)                     // chiều cao component
Text('...', style: TextStyle(fontSize: 14.sp))  // font ngoài DS token
border: Border.all(width: 1.5.w)           // border width

// ❌ CẤM — hardcode tuyệt đối
Container(width: 40, height: 4)
SizedBox(height: 56)
```

### KHÔNG dùng `const` với DS tokens

Vì DS tokens là runtime getters, **không thể** dùng `const` cho bất kỳ constructor nào chứa chúng:

```dart
// ❌ CẤM — compile error
const SizedBox(height: DSSpacing.s6)
const EdgeInsets.all(DSSpacing.s4)
const RoundedRectangleBorder(borderRadius: DSRadius.mdAll)
const IconThemeData(size: DSIconSize.md)
const TextTheme(bodyLarge: DSTextStyle.bodyLarge)

// ✅ ĐÚNG — không có const
SizedBox(height: DSSpacing.s6)
EdgeInsets.all(DSSpacing.s4)
RoundedRectangleBorder(borderRadius: DSRadius.mdAll)
IconThemeData(size: DSIconSize.md)
TextTheme(bodyLarge: DSTextStyle.bodyLarge)

// ✅ const vẫn OK với Color và Duration (chúng là const)
const BorderSide(color: DSColors.brandPrimary, width: 1.5)
const Duration(milliseconds: 200)
```

### Import ScreenUtil khi dùng extension trực tiếp

DS token files tự import ScreenUtil. Nhưng nếu widget file cần dùng `.w` `.h` `.r` `.sp` trực tiếp:

```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';
```

### Khi generate lại tokens

Generator đã được cập nhật để tự tạo ScreenUtil getters. Chạy bình thường:

```bash
dart run tools/generate_tokens.dart
```

---

## RULE 02 — WIDGET MAPPING (KHÔNG DÙNG FLUTTER THUẦN)

| ❌ Flutter thuần | ✅ DS Widget |
|----------------|-------------|
| `ElevatedButton` | `DSButton(variant: DSButtonVariant.filled)` |
| `OutlinedButton` | `DSButton(variant: DSButtonVariant.outlined)` |
| `TextButton` | `DSButton(variant: DSButtonVariant.ghost)` |
| `TextField` / `TextFormField` | `DSInput(...)` |
| `Card` | `DSCard(variant: DSCardVariant.elevated)` |
| `CircleAvatar` | `DSAvatar.initials/network/icon(...)` |
| `Chip` (status badge) | `DSBadge(...)` |
| `showModalBottomSheet` | `DSBottomSheet.show(...)` |
| `showDialog` + `AlertDialog` | `DSDialog.confirm(...)` / `DSDialog.alert(...)` |

```dart
import '../design_system.dart';   // 1 import duy nhất
```

---

## RULE 03 — PATTERN UI / LOGIC

Designer tạo UI shell → Dev wire action slots. AI phải tôn trọng sự tách biệt này.

```dart
// Designer zone — visual đầy đủ, action slot để null + comment
DSButton(
  label:   'Delete',
  variant: DSButtonVariant.destructive,
  onPressed: null,   // TODO(dev): implement delete
)

// Developer zone — không đổi visual, chỉ thêm callback
DSButton(
  label:     'Delete',                    // ← giữ nguyên
  variant:   DSButtonVariant.destructive, // ← giữ nguyên
  isLoading: _isDeleting,                 // ← dev thêm
  onPressed: _isDeleting ? null : () async {
    final ok = await DSDialog.confirm(
      context:       context,
      title:         'Delete?',
      isDestructive: true,
    );
    if (ok == true) _delete();            // ← dev logic
  },
)
```

---

## RULE 04 — CATALOG PATTERN (khi thêm component mới vào DS)

### Cấu trúc bắt buộc cho mọi detail screen

```dart
// lib/catalog/screens/my_widget_screen.dart

import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';   // ← BẮT BUỘC import này

class CatalogMyWidgetScreen extends StatelessWidget {
  const CatalogMyWidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'My Widget',
      searchHint: 'Search variant, usage...',
      entries: [
        CatalogEntry(
          name:        'Default Variant',
          description: 'Brief description — khi nào dùng variant này',
          tags:        ['default', 'variant', 'keyword for search'],
          builder: (_) => /* preview widget — dùng DS components */,
        ),
        CatalogEntry(
          name:        'Another Variant',
          description: '...',
          tags:        ['...'],
          builder: (ctx) => /* ctx nếu cần context cho snackbar/dialog */,
        ),
      ],
    );
  }
}
```

### CatalogEntry — quy tắc viết

```dart
CatalogEntry(
  name:        'Tên variant',                    // hiển thị như heading
  description: 'Giải thích ngắn gọn',           // subtitle nhỏ dưới name
  tags:        ['keyword1', 'keyword2'],         // dùng cho search filter
  builder: (_) => Widget(),                      // preview trong bordered box
  // hoặc:
  builder: (ctx) => DSButton(                   // dùng ctx khi cần show snackbar
    onPressed: () => ScaffoldMessenger.of(ctx).showSnackBar(...),
  ),
)
```

**Tags phải đủ rộng để search được:**
- Tên variant: `'filled'`, `'outlined'`
- Use case: `'primary action'`, `'delete'`, `'form'`
- Keyword mô tả: `'loading'`, `'icon'`, `'full width'`

### Đăng ký category mới vào Home Screen

Thêm vào `_categories` list trong `lib/catalog/design_catalog.dart`:

```dart
_Category(
  id:          'my_widget',                       // unique id, snake_case
  title:       'My Widget',                       // hiển thị trên card
  subtitle:    'Default · Variant A · Variant B', // mô tả ngắn
  icon:        Icons.widget_icon_outlined,        // icon trên card
  color:       Color(0xFFXXXXXX),                 // accent color (không hardcode DS token)
  count:       'N variants',                      // label dưới cùng card
  tags:        ['keyword', 'search', 'term'],     // cho home search
  destination: const CatalogMyWidgetScreen(),     // const widget
),
```

### Navigation từ Home → Detail (chuẩn, không thay đổi)

```dart
// Đã được implement trong _CategoryCard — không cần viết lại
Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder:        (_, _, _) => category.destination,
    transitionDuration: DSDuration.normal,
    transitionsBuilder: (_, anim, _, child) => SlideTransition(
      position: Tween(begin: const Offset(1, 0), end: Offset.zero)
          .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
      child: child,
    ),
  ),
)
```

### Home Screen — cấu trúc không thay đổi

`design_catalog.dart` dùng `CustomScrollView` + `SliverAppBar`:
- `SliverAppBar` — pinned/floating/snap, expandedHeight: 160, có search bar ở bottom
- `SliverGrid` — 2 cột, `childAspectRatio: 1.1`, mỗi cell là `_CategoryCard`
- `_CategoryCard` — `DSCard(variant: outlined, padding: EdgeInsets.zero)`
- Empty state khi search không có kết quả: `_EmptySearch`

### CatalogSearchBar — dùng khi cần custom search

```dart
// lib/catalog/widgets/catalog_search_bar.dart
CatalogSearchBar(
  controller: _searchCtrl,
  hint:       'Search...',
  onChanged:  (v) => setState(() => _query = v),
)
// Features: clear button (X) tự hiện khi có text, cursor màu brandPrimary
```

---

## RULE 05 — KHÔNG SỬA FILE GENERATED

```dart
// ❌ CẤM — sửa tay
// lib/core/tokens/design_tokens.dart  ← auto-generated

// ✅ Đúng — sửa JSON rồi generate lại
// 1. Sửa assets/design_tokens/tokens.json
// 2. dart run tools/generate_tokens.dart
```

---

## RULE 06 — SCREEN STRUCTURE CHUẨN

```dart
import 'package:flutter/material.dart';
import '../design_system.dart';

class ExampleScreen extends StatelessWidget {
  const ExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor:        DSColors.surfaceBackground,
        elevation:              0,
        scrolledUnderElevation: 1,
        title: Text('Title', style: DSTextStyle.titleLarge),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(DSSpacing.s6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [],
          ),
        ),
      ),
    );
  }
}
```

---

## RULE 07 — SPACING & LAYOUT

```dart
// ✅ Gap giữa các widget
SizedBox(height: DSSpacing.s6)                   // 16px vertical gap
SizedBox(width:  DSSpacing.s4)                   // 8px horizontal gap

// ✅ Padding
const EdgeInsets.all(DSSpacing.s6)
const EdgeInsets.symmetric(horizontal: DSSpacing.s6, vertical: DSSpacing.s4)
const EdgeInsets.fromLTRB(DSSpacing.s6, DSSpacing.s5, DSSpacing.s6, DSSpacing.s11)

// ❌ CẤM
SizedBox(height: 16)   EdgeInsets.all(16)   EdgeInsets.all(16.0)
```

---

## RULE 08 — TYPOGRAPHY

```dart
// ✅ Dùng DS style trực tiếp
Text('Heading', style: DSTextStyle.headlineLarge)

// ✅ Override màu/decoration bằng copyWith — KHÔNG override size/weight
Text('Caption', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary))
Text('Link',    style: DSTextStyle.bodyMedium.copyWith(
  color: DSColors.textLink, decoration: TextDecoration.underline,
))

// ❌ CẤM
Text('x', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))
```

---

## RULE 09 — DARK MODE

```dart
// ✅ Dùng DS surface tokens (auto dark/light qua AppTheme)
Container(color: DSColors.surfaceBackground)
Container(color: DSColors.surfaceSurface1)

// ✅ Nếu cần check thủ công
final isDark = Theme.of(context).brightness == Brightness.dark;
Container(color: isDark ? DSColors.neutral700 : DSColors.surfaceSurface1)

// ❌ CẤM
Container(color: Colors.white)
Container(color: const Color(0xFFFFFFFF))
```

---

## RULE 10 — NAVIGATION TRANSITION

```dart
// ✅ Slide transition chuẩn (đúng với catalog pattern)
Navigator.push(context, PageRouteBuilder(
  pageBuilder:        (_, _, _) => NextScreen(),
  transitionDuration: DSDuration.normal,
  transitionsBuilder: (_, anim, _, child) => SlideTransition(
    position: Tween(begin: const Offset(1, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
    child: child,
  ),
))

// ✅ Fade transition
transitionsBuilder: (_, anim, _, child) => FadeTransition(opacity: anim, child: child)

// ❌ CẤM
MaterialPageRoute(builder: ...)    // dùng được nhưng không có custom transition
```

---

## RULE 11 — BOTTOM SHEET & DIALOG

```dart
// ✅ LUÔN dùng DS wrappers
DSBottomSheet.show(context: context, title: 'Title', child: Content())
DSDialog.confirm(context: context, title: 'Title', onConfirm: () => _action())
DSDialog.alert(context: context, title: 'Info')

// ❌ CẤM
showModalBottomSheet(...)
showDialog(context: context, builder: (_) => AlertDialog(...))
```

---

## RULE 12 — INTERACTIVE PREVIEW TRONG CATALOG

Khi preview trong catalog cần interaction (snackbar, dialog, sheet):

```dart
// ✅ Dùng ctx từ builder parameter
CatalogEntry(
  name: 'Tappable Example',
  builder: (ctx) => DSButton(
    label:     'Tap me',
    onPressed: () => ScaffoldMessenger.of(ctx).showSnackBar(
      const SnackBar(
        content:  Text('Action triggered'),
        duration: DSDuration.slow,
        behavior: SnackBarBehavior.floating,
      ),
    ),
  ),
)

// ✅ Dialog trong catalog preview
builder: (ctx) => DSButton(
  onPressed: () => DSDialog.confirm(
    context: ctx,
    title:   'Preview Dialog',
  ),
)

// ✅ Bottom sheet trong catalog preview
builder: (ctx) => DSButton(
  onPressed: () => DSBottomSheet.show(
    context: ctx,
    title:   'Preview Sheet',
    child:   const Text('Content'),
  ),
)
```

---

## RULE 13 — FLUTTER WIDGETS ĐƯỢC PHÉP DÙNG

Chỉ dùng Flutter widget thuần cho các trường hợp **chưa có DS wrapper**:

```dart
// ✅ Layout — không có DS equivalent
Row, Column, Stack, Expanded, Flexible, Wrap, Spacer
SizedBox (với DSSpacing), SafeArea
ListView, GridView, CustomScrollView, SliverAppBar, SliverGrid
Padding (với DSSpacing), Container (decoration với DS tokens)
ClipRRect, ClipOval, GestureDetector, InkWell
PageRouteBuilder (với DSDuration + slide/fade transition)
PreferredSize, SlideTransition, FadeTransition, AnimatedContainer

// ✅ Input đặc biệt chưa có DS wrapper
DropdownButtonFormField, Slider, DatePicker (wrapped trong DS style)

// ❌ CẤM TUYỆT ĐỐI
ElevatedButton, OutlinedButton, TextButton
TextField, TextFormField (dùng trực tiếp)
Card (dùng trực tiếp)
CircleAvatar
showModalBottomSheet, showDialog + AlertDialog trực tiếp
Chip, FilterChip (cho status/badge)
```

---

## RULE 14 — KHAI BÁO WIDGET PRIVATE TRONG CATALOG SCREEN

Mỗi catalog screen có thể có private helper widgets bên dưới:

```dart
// ✅ Đúng — private widget trong cùng file
class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        child,
        const SizedBox(height: DSSpacing.s2),
        Text(label, style: DSTextStyle.labelSmall.copyWith(color: DSColors.textSecondary)),
      ],
    );
  }
}

// ✅ StatefulWidget cho interactive demo
class _StarRatingWidget extends StatefulWidget {
  const _StarRatingWidget();
  @override State<_StarRatingWidget> createState() => _StarRatingWidgetState();
}
class _StarRatingWidgetState extends State<_StarRatingWidget> {
  int _rating = 0;
  @override Widget build(BuildContext context) { /* ... */ }
}
```

---

## PERSONA RULES

### Khi DESIGNER vibe code (mô tả UI)

AI phải:
1. Map mô tả → DS tokens + widgets tương ứng
2. Tạo UI đầy đủ, action slots để `null` + `// TODO(dev): implement`
3. Nếu visual không có trong token → gợi ý sửa `tokens.json`:
   ```
   "Màu này chưa có trong design system.
    1. Thêm vào tokens.json rồi: dart run tools/generate_tokens.dart
    2. Hoặc dùng token gần nhất: DSColors.___"
   ```
4. Nếu component mới → tạo cả catalog screen theo RULE 04

**Designer prompts:**
```
"Tạo màn hình login với email + password field, button submit màu primary"
"Card danh sách sản phẩm, có ảnh, title, price, badge Sale"
"Bottom sheet để chọn địa chỉ với list các địa chỉ đã lưu"
```

### Khi DEVELOPER vibe code (wire logic)

AI phải:
1. KHÔNG thay đổi bất kỳ visual property nào (label, variant, size, color...)
2. Chỉ thêm: callbacks, controllers, state management, service calls
3. Handle loading: `isLoading: state.isLoading`
4. Handle error: `DSDialog.alert(context, title: 'Error', body: error.message)`

**Developer prompts:**
```
"Wire DSButton onPressed để call _authService.login()"
"Kết nối DSInput với Formz validation và BLoC"
"Tạo controller cho bottom sheet, load data từ API"
```

---

## CHECKLIST — AI tự kiểm tra trước khi output

- [ ] `import '../design_system.dart'` ở đầu file?
- [ ] Không có `Colors.xxx`, `Color(0xFF...)`, số ma thuật?
- [ ] Không có `const TextStyle(...)` với hardcode values?
- [ ] Dùng `DSSpacing.sN` cho mọi padding/margin/gap?
- [ ] Dùng `DSRadius.*` cho mọi border radius?
- [ ] Dùng DS widgets thay Flutter raw?
- [ ] Không sửa `lib/core/tokens/design_tokens.dart`?
- [ ] Catalog screen mới có đúng `CatalogDetailScaffold` + `CatalogEntry` pattern?
- [ ] Category mới đã đăng ký vào `_categories` trong `design_catalog.dart`?
- [ ] Navigation dùng `PageRouteBuilder` + `SlideTransition` + `DSDuration.normal`?
- [ ] KHÔNG có `const` trước `SizedBox/EdgeInsets/RoundedRectangleBorder/IconThemeData` khi dùng DS tokens?
- [ ] Hardcode kích thước ngoài DS token (nếu cần) dùng `.w` / `.h` / `.r` / `.sp`?

---

## LỖI PHỔ BIẾN — SCREENUTIL

```dart
// ❌ Lỗi SU1: const với DS token → compile error
const SizedBox(height: DSSpacing.s6)         // DSSpacing.s6 là getter, không phải const
const RoundedRectangleBorder(borderRadius: DSRadius.mdAll)

// ❌ Lỗi SU2: Hardcode kích thước khi cần responsive
Container(width: 40, height: 4)             // phải là 40.w, 4.h
Text('x', style: TextStyle(fontSize: 14))  // phải là 14.sp

// ❌ Lỗi SU3: Dùng .w/.h/.r/.sp trước khi ScreenUtil khởi tạo
// (ngoài widget tree — ví dụ: trong static const, top-level variable)
static const double size = DSSpacing.s6;    // không hợp lệ (getter không phải const)

// ❌ Lỗi SU4: Quên import khi dùng extension trực tiếp
// Container(width: 40.w)  →  The getter 'w' isn't defined
// Cần: import 'package:flutter_screenutil/flutter_screenutil.dart';
```

---

## LỖI PHỔ BIẾN

```dart
// ❌ Lỗi 1: Quên import
Widget build(...) { return DSButton(...); }   // error nếu thiếu import

// ❌ Lỗi 2: Mix hardcode với token
Padding(padding: const EdgeInsets.symmetric(horizontal: 16))  // hardcode!

// ❌ Lỗi 3: Thêm MaterialPageRoute thay vì PageRouteBuilder
Navigator.push(context, MaterialPageRoute(builder: (_) => Screen()))

// ❌ Lỗi 4: Catalog entry không có tags
CatalogEntry(name: 'X', builder: (_) => Widget())   // tags = [] → không searchable!

// ❌ Lỗi 5: Dùng __ hoặc ___ thay vì _ cho unused params
(_, __, ___) => widget          // lỗi lint Dart
(_, _, _)   => widget           // ✅ đúng

// ❌ Lỗi 6: Quên thêm category vào _categories list
// Tạo CatalogXxxScreen rồi nhưng quên đăng ký vào design_catalog.dart
```

---

## SNIPPET NHANH

### Catalog Screen mới (đầy đủ)
```dart
import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogXxxScreen extends StatelessWidget {
  const CatalogXxxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Xxx',
      searchHint: 'Search xxx type...',
      entries: [
        CatalogEntry(
          name:        'Default',
          description: 'Describe when to use this variant',
          tags:        ['xxx', 'default', 'basic'],
          builder: (_) => const DSButton(label: 'Preview', onPressed: null),
        ),
      ],
    );
  }
}
```

### Category entry cho _categories list
```dart
_Category(
  id:          'xxx',
  title:       'Xxx',
  subtitle:    'Variant A · Variant B',
  icon:        Icons.widget_outlined,
  color:       Color(0xFFAAAAAA),
  count:       'N variants',
  tags:        ['xxx', 'search', 'keyword'],
  destination: const CatalogXxxScreen(),
),
```

### Screen thực tế (login)
```dart
Scaffold(
  backgroundColor: DSColors.surfaceBackground,
  body: SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(DSSpacing.s6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome back', style: DSTextStyle.headlineLarge),
          const SizedBox(height: DSSpacing.s3),
          Text('Sign in to continue', style: DSTextStyle.bodyLarge.copyWith(color: DSColors.textSecondary)),
          const SizedBox(height: DSSpacing.s9),
          DSInput(label: 'Email', hint: 'your@email.com', leadingIcon: Icons.email_outlined),
          const SizedBox(height: DSSpacing.s5),
          DSPasswordInput(),
          const SizedBox(height: DSSpacing.s8),
          DSButton(label: 'Sign in', isFullWidth: true, onPressed: null /* TODO(dev) */),
          const SizedBox(height: DSSpacing.s5),
          DSButton(label: 'Forgot password?', variant: DSButtonVariant.ghost, isFullWidth: true, onPressed: null),
        ],
      ),
    ),
  ),
)
```

### Responsive Component (dùng ScreenUtil trực tiếp)
```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../design_system.dart';

// Avatar custom size ngoài DS token
Container(
  width:  48.r,
  height: 48.r,
  decoration: BoxDecoration(
    color:  DSColors.brandPrimaryLight,
    shape:  BoxShape.circle,
    border: Border.all(color: DSColors.brandPrimary, width: 2.w),
  ),
)

// Header banner với chiều cao adaptive
Container(
  height: 200.h,
  width:  double.infinity,
  padding: EdgeInsets.symmetric(horizontal: DSSpacing.s6, vertical: DSSpacing.s5),
  decoration: BoxDecoration(
    color:        DSColors.brandPrimary,
    borderRadius: DSRadius.lgAll,
  ),
  child: Text('Banner', style: DSTextStyle.headlineMedium.copyWith(color: DSColors.textOnPrimary)),
)
```

### Product Card (real-world)
```dart
DSCard(
  variant: DSCardVariant.elevated,
  onTap:   null, // TODO(dev): navigate
  padding: EdgeInsets.zero,
  child: Column(
    children: [
      Stack(children: [
        Container(height: 140, color: DSColors.surfaceSurface2,
          child: const Center(child: Icon(Icons.image_outlined, size: DSIconSize.xl, color: DSColors.neutral300))),
        const Positioned(top: DSSpacing.s3, left: DSSpacing.s3,
          child: DSBadge(label: 'Sale', variant: DSBadgeVariant.error)),
      ]),
      Padding(
        padding: const EdgeInsets.all(DSSpacing.s4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Product Name', style: DSTextStyle.labelLarge),
          const SizedBox(height: DSSpacing.s2),
          Text('\$99', style: DSTextStyle.titleSmall.copyWith(color: DSColors.brandPrimary)),
        ]),
      ),
    ],
  ),
)
```
