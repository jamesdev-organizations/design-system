# BIZ Design System

> Hệ thống design tokens-driven cho Flutter — Designer config qua JSON, Dev wire logic, Figma sync 2 chiều.

---

## Vibe Coding với AI

Trước khi bắt đầu vibe code với bất kỳ AI nào, **phải load rules trước**:

| AI Tool | Cách load rules |
|---------|----------------|
| **Claude Code** | Tự động — `CLAUDE.md` được load khi mở project |
| **Cursor** | Tự động — `.cursorrules` được load khi mở project |
| **GitHub Copilot** | Tự động — `.github/copilot-instructions.md` |
| **ChatGPT / Gemini / khác** | Copy toàn bộ `AI_RULES.md` → paste vào đầu chat |
| **Windsurf** | Copy `AI_RULES.md` → paste vào System Prompt trong Settings |
| **Bolt / Lovable / v0** | Copy `AI_RULES.md` → paste vào đầu prompt đầu tiên |

**Nếu AI không có auto-load:** Mở file `AI_RULES.md` → Copy All → Paste vào đầu cuộc trò chuyện TRƯỚC khi mô tả task.

---

## Mục lục

1. [Tổng quan kiến trúc](#1-tổng-quan-kiến-trúc)
2. [Cài đặt lần đầu](#2-cài-đặt-lần-đầu)
3. [Luồng làm việc hàng ngày](#3-luồng-làm-việc-hàng-ngày)
4. [Hướng dẫn Designer](#4-hướng-dẫn-designer)
5. [Hướng dẫn Developer](#5-hướng-dẫn-developer)
6. [Figma Integration](#6-figma-integration)
7. [Token Reference](#7-token-reference)
8. [Component API](#8-component-api)
9. [Mở rộng Design System](#9-mở-rộng-design-system)
- [Catalog Pattern](#catalog-pattern)
10. [Troubleshooting](#10-troubleshooting)

---

## 1. Tổng quan kiến trúc

### Triết lý thiết kế

Hệ thống được chia thành 2 tầng trách nhiệm rõ ràng:

```
┌─────────────────────────────────────────────────────────────┐
│  DESIGNER ZONE  (không cần biết code)                       │
│                                                             │
│  tokens.json        components.json        Figma Variables  │
│  (màu, font,        (button, card,         (source of       │
│   spacing...)        input config...)       truth option)   │
└─────────────────────────────┬───────────────────────────────┘
                              │ dart run tools/generate_tokens.dart
                              ▼
┌─────────────────────────────────────────────────────────────┐
│  GENERATED LAYER  (không sửa tay)                           │
│                                                             │
│  lib/core/tokens/design_tokens.dart                         │
│  (DSColors, DSTextStyle, DSSpacing, DSRadius...)            │
└─────────────────────────────┬───────────────────────────────┘
                              │ import
                              ▼
┌─────────────────────────────────────────────────────────────┐
│  DEV ZONE  (wire logic vào UI)                              │
│                                                             │
│  AppTheme  ──►  DSButton, DSCard, DSInput, DSDialog...      │
│                     │                                       │
│              onPressed: () => yourAction()   ◄── DEV fills  │
└─────────────────────────────────────────────────────────────┘
```

### Cấu trúc thư mục

```
biz_design_system/
│
├── assets/design_tokens/          ← DESIGNER EDITS THESE
│   ├── tokens.json                  Colors, typography, spacing, radius, shadow
│   └── components.json              Button, card, input, dialog... visual config
│
├── tools/
│   ├── generate_tokens.dart       ← Chạy sau khi designer update JSON
│   └── figma_sync.dart            ← Sync 2 chiều với Figma Variables
│
├── lib/
│   ├── design_system.dart         ← 1 import duy nhất cho toàn app
│   │
│   ├── core/
│   │   ├── tokens/
│   │   │   └── design_tokens.dart   GENERATED — không sửa tay
│   │   ├── theme/
│   │   │   └── app_theme.dart       Flutter ThemeData từ tokens
│   │   └── widgets/
│   │       ├── button/ds_button.dart
│   │       ├── input/ds_input.dart
│   │       ├── card/ds_card.dart
│   │       ├── badge/ds_badge.dart
│   │       ├── avatar/ds_avatar.dart
│   │       ├── bottom_sheet/ds_bottom_sheet.dart
│   │       └── dialog/ds_dialog.dart
│   │
│   └── catalog/
│       ├── design_catalog.dart    ← Home screen (grid tất cả categories + search)
│       ├── widgets/
│       │   ├── catalog_search_bar.dart   ← Shared search bar widget
│       │   └── detail_scaffold.dart      ← CatalogDetailScaffold + CatalogEntry
│       └── screens/
│           ├── colors_screen.dart
│           ├── typography_screen.dart
│           ├── buttons_screen.dart
│           ├── inputs_screen.dart
│           ├── badges_screen.dart
│           ├── avatars_screen.dart
│           ├── cards_screen.dart
│           ├── spacing_screen.dart
│           ├── shadows_screen.dart
│           ├── dialogs_screen.dart
│           └── bottom_sheets_screen.dart
│
└── docs/
    ├── DESIGNER_GUIDE.md
    └── DEVELOPER_GUIDE.md
```

---

## 2. Cài đặt lần đầu

### Yêu cầu

- Flutter SDK >= 3.11
- Dart SDK >= 3.11
- VS Code hoặc Android Studio

### Bước 1 — Clone và cài dependencies

```bash
git clone <repo-url>
cd biz_design_system
flutter pub get
```

### Bước 2 — Generate Dart từ JSON tokens

```bash
dart run tools/generate_tokens.dart
```

Output:
```
🎨 BIZ Design System — Token Generator
========================================
✅ Generated: lib/core/tokens/design_tokens.dart
✅ Generated: lib/core/tokens/component_tokens.dart

Done! Run "flutter hot reload" or restart the app to see changes.
```

### Bước 3 — Thêm font chữ (nếu dùng custom font)

1. Tải font về (Inter, JetBrains Mono hoặc font của dự án)
2. Bỏ vào `assets/fonts/`
3. Uncomment phần `fonts` trong `pubspec.yaml`
4. Cập nhật tên font trong `tokens.json`:

```json
"fontFamily": {
  "sans": { "$value": "YourFontName" }
}
```

5. Chạy lại generator và `flutter pub get`

### Bước 4 — Chạy app và xem catalog

```bash
flutter run
```

Màn hình đầu tiên là **Design Catalog** — designer verify visual ở đây.

---

## 3. Luồng làm việc hàng ngày

### Sơ đồ tổng quan

```
┌──────────────┐     sửa JSON      ┌─────────────────────┐
│              │ ─────────────────► │  tokens.json        │
│  DESIGNER    │                    │  components.json    │
│              │ ◄───────────────── │                     │
└──────────────┘   xem catalog app  └──────────┬──────────┘
                                               │
                                    báo dev hoặc CI/CD chạy
                                               │
                                               ▼
┌──────────────┐   hot reload      ┌─────────────────────┐
│              │ ◄───────────────── │  generate_tokens    │
│   APP UI     │                    │  .dart (script)     │
│              │                    └─────────────────────┘
└──────┬───────┘
       │
       │ dev wire actions
       ▼
┌──────────────┐
│  DEVELOPER   │  onPressed, onChanged, validator, onDismiss...
│              │
└──────────────┘
```

### Kịch bản 1 — Designer thay đổi màu primary

```
Designer:
  1. Mở assets/design_tokens/tokens.json
  2. Tìm: "primary": { "$value": "#1A73E8" }
  3. Sửa thành: "primary": { "$value": "#6200EE" }
  4. Save file
  5. Nhắn dev: "Tôi đã đổi màu primary sang tím"

Dev:
  6. dart run tools/generate_tokens.dart
  7. flutter hot reload (r)

Kết quả:
  - Toàn bộ button, link, active state đều đổi sang màu tím
  - Không cần sửa bất kỳ dòng code nào
```

### Kịch bản 2 — Designer thay đổi border radius button

```
Designer:
  1. Mở assets/design_tokens/components.json
  2. Tìm button > variant > filled > "radius"
  3. Sửa: "radius": "{radius.full}"  ← đổi sang pill shape
  4. Báo dev

Dev:
  5. dart run tools/generate_tokens.dart
  6. hot reload

Kết quả: Toàn bộ filled button trong app thành pill shape
```

### Kịch bản 3 — Dev thêm action vào button đã có UI

```dart
// Designer đã config visual — Dev chỉ wire callback
DSButton(
  label:     'Xóa tài khoản',
  variant:   DSButtonVariant.destructive,
  isLoading: _isDeleting,
  onPressed: _isDeleting ? null : () async {
    final confirmed = await DSDialog.confirm(
      context:       context,
      title:         'Xác nhận xóa?',
      body:          'Hành động này không thể hoàn tác.',
      confirmLabel:  'Xóa',
      isDestructive: true,
    );
    if (confirmed == true) {
      setState(() => _isDeleting = true);
      await _accountService.delete();
      Navigator.pop(context);
    }
  },
)
```

### Kịch bản 4 — Sync với Figma

```bash
# Designer update Figma Variables → Dev chạy:
dart run tools/figma_sync.dart diff    # xem diff trước
dart run tools/figma_sync.dart pull    # kéo về
dart run tools/generate_tokens.dart    # generate lại Dart
# flutter hot reload
```

---

## 4. Hướng dẫn Designer

> Bạn không cần biết code. Chỉ cần sửa 2 file JSON.

### 4.1 Cách đọc file JSON

```json
"ten_token": {
  "$value": "GIÁ TRỊ BẠN SỬA Ở ĐÂY",
  "$description": "Ghi chú giải thích token này dùng để làm gì"
}
```

**Quy tắc vàng:** Chỉ sửa phần `"$value"`. Không xóa key, không thêm dấu phẩy thừa.

### 4.2 Chỉnh màu sắc — `tokens.json`

**Format màu:**
- `#RRGGBB` — màu solid: `"#1A73E8"`
- `#AARRGGBB` — màu có opacity: `"#CC000000"` (CC hex = 80%)

**Bảng quy đổi opacity sang hex:**

| Opacity | Hex |   | Opacity | Hex |
|---------|-----|---|---------|-----|
| 100%    | FF  |   | 50%     | 80  |
| 90%     | E6  |   | 30%     | 4D  |
| 80%     | CC  |   | 20%     | 33  |
| 70%     | B3  |   | 10%     | 1A  |

**Các nhóm màu cần biết:**

| Nhóm | Dùng cho |
|------|---------|
| `color.brand.primary` | Button, link, active state, icon chính |
| `color.brand.primary-light` | Nền chip, badge, hover state |
| `color.brand.primary-dark` | Khi nhấn giữ button |
| `color.semantic.success/error/warning` | Trạng thái thành công/lỗi/cảnh báo |
| `color.text.primary` | Chữ chính |
| `color.text.secondary` | Chữ phụ, placeholder, caption |
| `color.surface.background` | Nền chính của app |
| `color.surface.surface-1` | Nền card |
| `color.surface.overlay` | Scrim khi mở modal |

**Ví dụ — đổi brand color:**
```json
"brand": {
  "primary":       { "$value": "#6200EE" },
  "primary-light": { "$value": "#EDE7F6" },
  "primary-dark":  { "$value": "#3700B3" }
}
```

### 4.3 Chỉnh typography — `tokens.json`

```json
"fontFamily": {
  "sans": { "$value": "Inter" }    ← Đổi tên font
}

"scale": {
  "headline-large": {
    "$value": {
      "size":          32,          ← Cỡ chữ (px)
      "weight":        700,         ← 400=regular, 600=semibold, 700=bold
      "height":        1.25,        ← Line height (1.25 = 125%)
      "letterSpacing": 0            ← Khoảng cách chữ
    }
  }
}
```

**Scale chữ từ lớn đến nhỏ:**

| Token | Size | Weight | Dùng cho |
|-------|------|--------|---------|
| `display-large` | 57px | 400 | Onboarding hero |
| `headline-large` | 32px | 700 | Tiêu đề trang |
| `headline-medium` | 28px | 700 | Tiêu đề section lớn |
| `title-large` | 22px | 600 | Tiêu đề card lớn |
| `title-medium` | 16px | 600 | Tiêu đề item, card header |
| `body-large` | 16px | 400 | Nội dung chính |
| `body-medium` | 14px | 400 | Nội dung phụ |
| `body-small` | 12px | 400 | Caption, helper text |
| `label-large` | 14px | 600 | Text trong button |
| `label-small` | 11px | 600 | Badge, chip nhỏ |

### 4.4 Chỉnh spacing — `tokens.json`

Spacing theo scale cố định (logical pixel):

```
s0=0   s1=2   s2=4   s3=6   s4=8   s5=12
s6=16  s7=20  s8=24  s9=32  s10=40 s11=48
```

### 4.5 Chỉnh border radius — `tokens.json`

```json
"radius": {
  "none":  { "$value": 0    },   ← vuông hoàn toàn
  "xs":    { "$value": 4    },
  "sm":    { "$value": 8    },
  "md":    { "$value": 12   },   ← mặc định button, input
  "lg":    { "$value": 16   },   ← card
  "xl":    { "$value": 24   },   ← sheet, dialog
  "full":  { "$value": 9999 }    ← pill / tròn hoàn toàn
}
```

### 4.6 Chỉnh components — `components.json`

**Button example:**
```json
"button": {
  "variant": {
    "filled": {
      "background":      "#1A73E8",       ← màu nền
      "backgroundHover": "#1557B0",       ← màu khi nhấn
      "foreground":      "#FFFFFF",       ← màu chữ
      "radius":          "{radius.md}"    ← bo góc (reference token)
    }
  },
  "size": {
    "md": {
      "height":    44,                    ← chiều cao (px)
      "paddingH":  16,                    ← padding ngang
      "textStyle": "label-large"          ← style chữ
    }
  }
}
```

**Token reference** — thay vì hardcode màu, tham chiếu tới token đã định nghĩa:
```json
"background": "{color.brand.primary}"    ← reference — tự cập nhật theo token
"background": "#1A73E8"                  ← hardcode — phải sửa thủ công
```

**Phần `"actions"` — không cần sửa:**
```json
"actions": {
  "$description": "DEV: Implement these callbacks",
  "onPressed": "() => __DEV_ACTION__"    ← ghi chú cho dev, bỏ qua
}
```

### 4.7 Verify trên app

Chạy app (`flutter run`) → màn hình đầu tiên là **Design Catalog**.

**Home screen** hiển thị grid 2 cột gồm tất cả categories. Có search bar để lọc nhanh.

Tap vào từng tile để vào **Detail screen** của category đó:
- Mỗi detail screen có search bar riêng để lọc variant
- Mỗi entry hiển thị preview widget thực tế (interactive — có thể tap, mở sheet, dialog)
- Vuốt trái hoặc nhấn back để quay về Home

Categories hiện có: Colors, Typography, Buttons, Inputs, Badges, Avatars, Cards, Spacing, Shadows & Radius, Dialogs, Bottom Sheets.

---

## 5. Hướng dẫn Developer

### 5.1 Import

```dart
import '../design_system.dart';
```

### 5.2 Setup theme

```dart
MaterialApp(
  theme:     AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system,
)
```

### 5.3 Dùng tokens

```dart
// Colors
Container(color: DSColors.brandPrimary)
Text('x', style: TextStyle(color: DSColors.textSecondary))

// Typography
Text('Heading', style: DSTextStyle.headlineLarge)
Text('Body',    style: DSTextStyle.bodyMedium)
// Override
DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)

// Spacing
Padding(padding: EdgeInsets.all(DSSpacing.s6))          // 16px
SizedBox(height: DSSpacing.s8)                           // 24px

// Radius
DSRadius.mdAll                                           // BorderRadius
BorderRadius.circular(DSRadius.md)                       // from double

// Shadow
BoxDecoration(boxShadow: DSShadow.md)

// Duration
AnimatedContainer(duration: DSDuration.normal)           // 200ms

// Icon size
Icon(Icons.add, size: DSIconSize.md)                     // 24px
```

### 5.4 Wire actions — DSButton

```dart
// Basic
DSButton(
  label:     'Save',
  onPressed: () => _save(),
)

// Loading state
DSButton(
  label:     'Submitting...',
  isLoading: _isLoading,
  onPressed: _isLoading ? null : () async {
    setState(() => _isLoading = true);
    await _api.submit();
    setState(() => _isLoading = false);
  },
)

// Với BLoC
BlocBuilder<FormBloc, FormState>(
  builder: (ctx, state) => DSButton(
    label:     'Login',
    isLoading: state.isSubmitting,
    onPressed: state.isValid
        ? () => ctx.read<FormBloc>().add(FormSubmitted())
        : null,
  ),
)

// Full width + trailing icon
DSButton(
  label:         'Continue',
  isFullWidth:   true,
  trailingIcon:  Icons.arrow_forward,
  onPressed:     () => Navigator.pushNamed(context, '/next'),
)
```

### 5.5 Wire actions — DSInput

```dart
final _ctrl    = TextEditingController();
final _formKey = GlobalKey<FormState>();

// Basic
DSInput(
  label:       'Email',
  hint:        'your@email.com',
  controller:  _ctrl,
  keyboardType: TextInputType.emailAddress,
  leadingIcon: Icons.email_outlined,
  onChanged:   (v) => _onEmailChanged(v),
  onSubmitted: (_) => FocusScope.of(context).nextFocus(),
  validator: (v) {
    if (v == null || v.isEmpty) return 'Required';
    if (!v.contains('@'))       return 'Invalid email';
    return null;
  },
)

// Password (show/hide built-in)
DSPasswordInput(
  controller: _pwdCtrl,
  validator:  (v) => (v?.length ?? 0) < 8 ? 'Min 8 chars' : null,
  onSubmitted: (_) => _submitForm(),
)

// Submit form
DSButton(
  label:     'Submit',
  isFullWidth: true,
  onPressed: () {
    if (_formKey.currentState!.validate()) _submit();
  },
)
```

### 5.6 Wire actions — DSCard

```dart
// Tappable — navigate
DSCard(
  variant: DSCardVariant.elevated,
  onTap:   () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DetailScreen(id: item.id)),
  ),
  child: ItemContent(item: item),
)

// Long press — context menu
DSCard(
  onTap:       () => _open(item),
  onLongPress: () => _showContextMenu(item),
  child:       ItemContent(item: item),
)
```

### 5.7 Wire actions — DSBottomSheet

```dart
// Basic
DSBottomSheet.show(
  context: context,
  title:   'Sort Options',
  child:   SortWidget(
    onSelected: (sort) {
      Navigator.pop(context);
      _applySorting(sort);
    },
  ),
)

// Với dismiss callback
DSBottomSheet.show(
  context:   context,
  title:     'Edit Profile',
  onDismiss: () => _reloadData(),
  child:     EditForm(),
)

// Không thể đóng (force user action)
DSBottomSheet.show(
  context:       context,
  isDismissible: false,
  title:         'Rate Experience',
  child:         RatingWidget(
    onSubmit: (r) { Navigator.pop(context); _save(r); },
  ),
)
```

### 5.8 Wire actions — DSDialog

```dart
// Confirm — await result
final ok = await DSDialog.confirm(
  context:       context,
  title:         'Cancel order?',
  body:          'This cannot be undone.',
  confirmLabel:  'Yes, cancel',
  isDestructive: true,
);
if (ok == true) _cancelOrder();

// Alert (no cancel)
await DSDialog.alert(
  context: context,
  title:   'Payment successful',
  icon:    Icons.check_circle_outline,
);
_navigateNext();

// Callback style
DSDialog.confirm(
  context:   context,
  title:     'Remove item?',
  onConfirm: () => _remove(item),
  onCancel:  () => _log('cancelled'),
)

// Custom content
DSDialog.confirm(
  context:  context,
  title:    'Select method',
  content:  MethodPicker(onSelected: (m) => _method = m),
  onConfirm: () => _confirm(_method),
)
```

### 5.9 Thêm Catalog vào debug menu

```dart
ListTile(
  leading: const Icon(Icons.design_services),
  title:   const Text('Design System Catalog'),
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const DesignCatalog()),
  ),
)
```

### 5.10 Chạy lại generator

```bash
# Sau khi designer update JSON
dart run tools/generate_tokens.dart

# Auto-watch khi file thay đổi (cần watchexec: brew install watchexec)
watchexec -e json dart run tools/generate_tokens.dart
```

---

## 6. Figma Integration

### 6.1 Setup Figma Access Token

1. Figma → avatar trên cùng → **Settings** → tab **Security**
2. Click **Generate new token** → đặt tên `biz-design-system`
3. Scope: `File content` + `Variables` (Read + Write)
4. Copy token

```bash
# Thêm vào ~/.zshrc hoặc ~/.bashrc
export FIGMA_TOKEN="figd_xxxxxxxxxxxxxxxxxxxx"
export FIGMA_FILE_ID="ABCD1234EFGHxxxx"    # từ URL figma.com/design/{FILE_ID}/...
```

### 6.2 Figma Variables naming convention

Để sync hoạt động, đặt tên variable trong Figma theo pattern:

| Figma Collection | Variable Name | Token Flutter |
|-----------------|---------------|---------------|
| `Colors` | `brand/primary` | `color.brand.primary` |
| `Colors` | `semantic/success` | `color.semantic.success` |
| `Colors` | `text/primary` | `color.text.primary` |
| `Spacing` | `s6` | `spacing.6` |
| `Radius` | `md` | `radius.md` |

### 6.3 Các lệnh sync

```bash
dart run tools/figma_sync.dart diff    # xem diff — không thay đổi gì
dart run tools/figma_sync.dart pull    # Figma → tokens.json
dart run tools/figma_sync.dart push    # tokens.json → Figma
```

### 6.4 Workflow đầy đủ với Figma

```
Designer update Figma Variables
          │
          ▼
dart run tools/figma_sync.dart diff    ← review trước
dart run tools/figma_sync.dart pull    ← pull về
dart run tools/generate_tokens.dart    ← generate Dart
flutter hot reload                     ← thấy thay đổi ngay
          │
          ▼
Designer verify trên Design Catalog screen
```

### 6.5 Figma MCP với Claude Code

**Setup `.claude/settings.json`:**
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

**Prompt examples:**
```
"Lấy toàn bộ color variables từ Figma file [URL] và cập nhật tokens.json"
"So sánh tokens.json với Figma và cho biết điểm khác nhau"
"Designer đổi màu primary sang #6200EE trong Figma, sync về và generate lại"
```

### 6.6 CI/CD auto-sync

```yaml
# .github/workflows/sync-tokens.yml
name: Sync Design Tokens
on:
  repository_dispatch:
    types: [figma-update]   # Figma webhook trigger
  workflow_dispatch:         # manual trigger

jobs:
  sync:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: dart-lang/setup-dart@v1
      - name: Pull from Figma
        env:
          FIGMA_TOKEN:   ${{ secrets.FIGMA_TOKEN }}
          FIGMA_FILE_ID: ${{ secrets.FIGMA_FILE_ID }}
        run: dart run tools/figma_sync.dart pull
      - name: Generate Dart tokens
        run: dart run tools/generate_tokens.dart
      - name: Open PR
        uses: peter-evans/create-pull-request@v6
        with:
          title:          "design: sync tokens from Figma"
          branch:         "auto/sync-design-tokens"
          commit-message: "design: update tokens from Figma Variables"
```

---

## 7. Token Reference

### Colors

```dart
DSColors.brandPrimary           DSColors.brandPrimaryLight
DSColors.brandPrimaryDark       DSColors.brandSecondary
DSColors.brandTertiary

DSColors.semanticSuccess        DSColors.semanticSuccessLight
DSColors.semanticError          DSColors.semanticErrorLight
DSColors.semanticWarning        DSColors.semanticWarningLight

DSColors.textPrimary            DSColors.textSecondary
DSColors.textDisabled           DSColors.textOnPrimary
DSColors.textLink

DSColors.surfaceBackground      DSColors.surfaceSurface1
DSColors.surfaceSurface2        DSColors.surfaceOverlay

DSColors.borderDefault          DSColors.borderFocused
DSColors.borderError            DSColors.borderDisabled

DSColors.neutral0  (white)      DSColors.neutral100
DSColors.neutral200             DSColors.neutral300
DSColors.neutral400             DSColors.neutral500
DSColors.neutral600             DSColors.neutral700
DSColors.neutral800             DSColors.neutral900 (black)
```

### Typography

```dart
DSTextStyle.displayLarge    DSTextStyle.displayMedium    DSTextStyle.displaySmall
DSTextStyle.headlineLarge   DSTextStyle.headlineMedium   DSTextStyle.headlineSmall
DSTextStyle.titleLarge      DSTextStyle.titleMedium      DSTextStyle.titleSmall
DSTextStyle.bodyLarge       DSTextStyle.bodyMedium       DSTextStyle.bodySmall
DSTextStyle.labelLarge      DSTextStyle.labelMedium      DSTextStyle.labelSmall
DSTextStyle.monoMedium

DSFontFamily.sans    DSFontFamily.mono
```

### Spacing

```dart
DSSpacing.s0   // 0      DSSpacing.s1  // 2      DSSpacing.s2  // 4
DSSpacing.s3   // 6      DSSpacing.s4  // 8      DSSpacing.s5  // 12
DSSpacing.s6   // 16 ★   DSSpacing.s7  // 20     DSSpacing.s8  // 24 ★
DSSpacing.s9   // 32     DSSpacing.s10 // 40     DSSpacing.s11 // 48
DSSpacing.s12  // 56     DSSpacing.s13 // 64     DSSpacing.s14 // 80
```

### Border Radius

```dart
DSRadius.none  (0)     DSRadius.noneAll
DSRadius.xs    (4)     DSRadius.xsAll
DSRadius.sm    (8)     DSRadius.smAll
DSRadius.md    (12)    DSRadius.mdAll    ← button, input
DSRadius.lg    (16)    DSRadius.lgAll    ← card
DSRadius.xl    (24)    DSRadius.xlAll    ← sheet, dialog
DSRadius.r2xl  (32)    DSRadius.r2xlAll
DSRadius.full  (9999)  DSRadius.fullAll  ← pill, circular
```

### Shadow & Duration

```dart
DSShadow.none   DSShadow.sm   DSShadow.md   DSShadow.lg   DSShadow.xl

DSDuration.fast    // 100ms
DSDuration.normal  // 200ms
DSDuration.slow    // 350ms
DSDuration.slower  // 500ms

DSIconSize.xs  // 16    DSIconSize.sm  // 20    DSIconSize.md  // 24
DSIconSize.lg  // 32    DSIconSize.xl  // 40    DSIconSize.r2xl // 48
```

---

## 8. Component API

### DSButton

| Prop | Type | Default | Mô tả |
|------|------|---------|-------|
| `label` | `String?` | — | Text |
| `onPressed` | `VoidCallback?` | `null` | **DEV** — `null` = disabled |
| `onLongPress` | `VoidCallback?` | `null` | **DEV** |
| `variant` | `DSButtonVariant` | `filled` | filled / outlined / ghost / destructive |
| `size` | `DSButtonSize` | `md` | sm / md / lg |
| `leadingIcon` | `IconData?` | `null` | Icon trước label |
| `trailingIcon` | `IconData?` | `null` | Icon sau label |
| `isLoading` | `bool` | `false` | Spinner thay thế content |
| `isFullWidth` | `bool` | `false` | Stretch 100% width |

### DSInput

| Prop | Type | Mô tả |
|------|------|-------|
| `label` | `String?` | Floating label |
| `hint` | `String?` | Placeholder |
| `controller` | `TextEditingController?` | **DEV** |
| `onChanged` | `ValueChanged<String>?` | **DEV** |
| `onSubmitted` | `ValueChanged<String>?` | **DEV** |
| `validator` | `FormFieldValidator?` | **DEV** |
| `obscureText` | `bool` | Password mode |
| `maxLines` | `int` | `>1` = textarea |
| `readOnly` | `bool` | Chỉ đọc |
| `leadingIcon` / `trailingIcon` | `IconData?` | Icons |
| `onTrailingTap` | `VoidCallback?` | **DEV** |

### DSCard

| Prop | Type | Default | Mô tả |
|------|------|---------|-------|
| `child` | `Widget` | required | Nội dung |
| `variant` | `DSCardVariant` | `elevated` | elevated / outlined / filled |
| `onTap` | `VoidCallback?` | `null` | **DEV** — `null` = static |
| `onLongPress` | `VoidCallback?` | `null` | **DEV** |
| `padding` | `EdgeInsetsGeometry?` | token | Custom padding |

### DSBadge

| Constructor | Mô tả |
|------------|-------|
| `DSBadge(label:, variant:)` | Text badge |
| `DSBadge.dot(variant:)` | Dot indicator |
| `DSBadge.count(count:)` | Numeric — auto `99+` |

Variants: `neutral` / `primary` / `success` / `error` / `warning`

### DSAvatar

| Constructor | Mô tả |
|------------|-------|
| `DSAvatar.network(url:)` | Network image |
| `DSAvatar.initials(name:)` | Extract initials từ full name |
| `DSAvatar.icon(icon:)` | Icon fallback |

Sizes: `xs(24)` / `sm(32)` / `md(40)` / `lg(56)` / `xl(72)`

### DSBottomSheet.show()

| Param | Mô tả |
|-------|-------|
| `child` | Nội dung (required) |
| `title` | Header title |
| `onDismiss` | **DEV** — callback khi đóng |
| `isDismissible` | `false` = force action |
| `actions` | List widget trên header |

### DSDialog.confirm() / .alert()

| Param | Mô tả |
|-------|-------|
| `title` | required |
| `body` | Mô tả |
| `content` | Custom widget slot |
| `confirmLabel` / `cancelLabel` | Button labels |
| `onConfirm` / `onCancel` | **DEV** callbacks |
| `isDestructive` | Đỏ confirm button |
| `icon` | Icon trên dialog |

---

## 9. Mở rộng Design System

### Thêm component mới

**Bước 1 — Designer:** Thêm vào `components.json`
```json
"chip": {
  "background":  "{color.neutral.100}",
  "selectedBg":  "{color.brand.primary-light}",
  "foreground":  "{color.text.primary}",
  "radius":      "{radius.full}",
  "textStyle":   "label-medium",
  "actions": {
    "onSelected": "(bool selected) => __DEV_ACTION__"
  }
}
```

**Bước 2 — Dev:** Tạo `lib/core/widgets/chip/ds_chip.dart`
```dart
class DSChip extends StatelessWidget {
  const DSChip({
    super.key,
    required this.label,
    this.selected   = false,
    this.onSelected,           // DEV ACTION SLOT
  });

  final String  label;
  final bool    selected;
  final ValueChanged<bool>? onSelected;   // DEV

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label:      Text(label),
      selected:   selected,
      onSelected: onSelected,
      // visual từ tokens
      backgroundColor:  DSColors.neutral100,
      selectedColor:    DSColors.brandPrimaryLight,
      labelStyle:       DSTextStyle.labelMedium,
      shape: const RoundedRectangleBorder(
        borderRadius: DSRadius.fullAll,
      ),
    );
  }
}
```

**Bước 3:** Export trong `lib/design_system.dart`
```dart
export 'core/widgets/chip/ds_chip.dart';
```

**Bước 4:** Thêm vào catalog để designer verify (xem [Catalog Pattern](#catalog-pattern) bên dưới).

### Thêm token mới

Thêm vào `tokens.json`:
```json
"zIndex": {
  "modal":   { "$value": 100 },
  "tooltip": { "$value": 200 },
  "toast":   { "$value": 300 }
}
```

Thêm tay vào `lib/core/tokens/design_tokens.dart` (với comment "MANUAL"):
```dart
// MANUAL — not generated
abstract final class DSZIndex {
  static const int modal   = 100;
  static const int tooltip = 200;
  static const int toast   = 300;
}
```

---

## Catalog Pattern

### Kiến trúc multi-screen

```
DesignCatalog (Home)
  └── SliverAppBar (pinned + floating + snap, expandedHeight: 160)
      ├── Logo + title + category count
      └── CatalogSearchBar (bottom: PreferredSize height: 60)
  └── SliverGrid (2 columns, childAspectRatio: 1.1)
      └── _CategoryCard × N
            └── onTap → PageRouteBuilder + SlideTransition
                         └── CatalogXxxScreen (detail)
                               └── CatalogDetailScaffold
                                     ├── AppBar + CatalogSearchBar
                                     └── ListView.separated
                                           └── CatalogEntry × M (filtered)
```

### Thêm màn hình catalog mới

**Bước 1 — Tạo file** `lib/catalog/screens/my_component_screen.dart`:

```dart
import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogMyComponentScreen extends StatelessWidget {
  const CatalogMyComponentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'My Component',
      searchHint: 'Search variant...',
      entries: [
        CatalogEntry(
          name:        'Basic',
          description: 'DSMyComponent — mô tả ngắn',
          tags:        ['basic', 'my', 'component'],
          builder: (ctx) => DSMyComponent(onTap: () {}),
        ),
        // Nếu cần show sheet/dialog — dùng ctx từ builder
        CatalogEntry(
          name:    'With Sheet',
          tags:    ['sheet', 'interactive'],
          builder: (ctx) => DSButton(
            label:     'Open',
            onPressed: () => DSBottomSheet.show(context: ctx, child: ...),
          ),
        ),
      ],
    );
  }
}

// Widget phức tạp → tách private class CÙNG FILE
class _MyHelper extends StatefulWidget { ... }
```

**Bước 2 — Đăng ký** trong `_categories` ở `design_catalog.dart`:

```dart
_Category(
  id:          'my_component',
  title:       'My Component',
  subtitle:    'Variant A · Variant B',
  icon:        Icons.widgets_outlined,
  color:       DSColors.brandSecondary,
  count:       '2 variants',
  tags:        ['my', 'component', 'custom'],
  destination: CatalogMyComponentScreen(),
),
```

**Bước 3 — Import** file screen mới ở đầu `design_catalog.dart`:
```dart
import 'screens/my_component_screen.dart';
```

### CatalogEntry — quy tắc quan trọng

| Thuộc tính | Mô tả |
|-----------|-------|
| `name` | Tên hiển thị, dùng để search |
| `description` | Mô tả ngắn (optional) |
| `tags` | List synonyms để tăng searchability |
| `builder: (ctx) =>` | Luôn dùng `ctx` này cho interactive preview |

### Lint rules — single `_`

```dart
// ✅ Đúng
separatorBuilder: (_, _) => const SizedBox(height: DSSpacing.s6)
pageBuilder:      (_, _, _) => destination
transitionsBuilder: (_, anim, _, child) => SlideTransition(...)

// ❌ Sai
separatorBuilder: (_, __) => ...           // multiple underscores
pageBuilder:      (_, __, ___) => ...      // lint warning
```

---

## 10. Troubleshooting

### "Sửa JSON nhưng app không đổi"

```bash
dart run tools/generate_tokens.dart    # step 1: generate
# Sau đó: Shift+R trong terminal để Hot Restart (không phải hot reload)
```

### "Lỗi JSON syntax"

Dùng VS Code với extension **Prettier** hoặc validate nhanh:
```bash
dart run -e "
import 'dart:convert';
import 'dart:io';
jsonDecode(File('assets/design_tokens/tokens.json').readAsStringSync());
print('JSON valid');
"
```

Lỗi hay gặp:
- Dấu phẩy thừa sau item cuối: `{ "a": 1, }` → `{ "a": 1 }`
- Dùng nháy đơn thay nháy đôi: `'value'` → `"value"`

### "Figma sync lỗi 403 Forbidden"

- Token hết hạn → tạo token mới trong Figma Settings > Security
- Token thiếu scope Variables → tạo lại với đúng permissions
- FILE_ID sai → lấy lại từ URL Figma

### "Font không hiện đúng"

1. Tên font trong `tokens.json` phải khớp chính xác với tên trong `pubspec.yaml`
2. Phân biệt hoa thường: `"Inter"` ≠ `"inter"`
3. File font phải tồn tại trong `assets/fonts/`
4. Chạy `flutter pub get` sau khi thêm font

### "Component không apply style từ token"

Kiểm tra không hardcode màu/size:
```dart
// Sai
Text('x', style: TextStyle(color: Color(0xFF1A73E8)))

// Đúng
Text('x', style: TextStyle(color: DSColors.brandPrimary))
```

### "Dark mode không hoạt động"

Kiểm tra `MaterialApp` đã có đủ:
```dart
theme:     AppTheme.light,
darkTheme: AppTheme.dark,
themeMode: ThemeMode.system,   // hoặc ThemeMode.dark để test
```

---

## Quick Reference

```
╔══════════════════════════════════════════════════════╗
║           DESIGNER — CHEAT SHEET                    ║
╠══════════════════════════════════════════════════════╣
║  Sửa:  assets/design_tokens/tokens.json            ║
║        assets/design_tokens/components.json         ║
║                                                      ║
║  Chỉ sửa "$value". Không xóa key khác.              ║
║                                                      ║
║  Sau khi sửa: báo dev chạy lệnh bên dưới            ║
║  Verify: chạy app → xem Design Catalog              ║
╚══════════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════════╗
║           DEVELOPER — CHEAT SHEET                   ║
╠══════════════════════════════════════════════════════╣
║  Sau khi designer update JSON:                      ║
║    dart run tools/generate_tokens.dart              ║
║    flutter hot restart (Shift+R)                    ║
║                                                      ║
║  Figma sync:                                        ║
║    dart run tools/figma_sync.dart diff              ║
║    dart run tools/figma_sync.dart pull              ║
║    dart run tools/figma_sync.dart push              ║
║                                                      ║
║  Import: import '../design_system.dart';            ║
║  Theme:  theme: AppTheme.light                      ║
║                                                      ║
║  Tokens: DSColors.*  DSTextStyle.*  DSSpacing.*     ║
║          DSRadius.*  DSShadow.*     DSDuration.*    ║
╚══════════════════════════════════════════════════════╝
```
