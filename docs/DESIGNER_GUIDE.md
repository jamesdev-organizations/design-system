# Designer Guide — BIZ Design System

Bạn **không cần biết code**. Toàn bộ việc config giao diện đều qua 2 file JSON.

---

## 2 File bạn cần quan tâm

| File | Dùng để làm gì |
|------|----------------|
| `assets/design_tokens/tokens.json` | Colors, Typography, Spacing, Radius, Shadow |
| `assets/design_tokens/components.json` | Button, Input, Card, Badge, Avatar,... |

---

## Workflow của Designer

```
1. Mở file JSON trong VS Code (hoặc bất kỳ text editor nào)
2. Chỉnh sửa giá trị bạn muốn thay đổi
3. Báo dev: "Tôi đã update tokens.json"
4. Dev chạy: dart run tools/generate_tokens.dart
5. App tự động cập nhật toàn bộ UI
```

---

## Cách đọc file tokens.json

```json
"color": {
  "brand": {
    "primary": {
      "$value": "#1A73E8",          ← Đây là giá trị bạn sửa (HEX color)
      "$description": "Main brand color"   ← Ghi chú cho bạn đọc
    }
  }
}
```

**Chỉ sửa phần `$value`**. Không xóa các key khác.

---

## Colors — Cách chỉnh màu

### Format màu
- `#RRGGBB` — màu bình thường: `#1A73E8`  
- `#AARRGGBB` — màu có độ trong suốt: `#CC000000` (CC = 80% opacity)

### Các nhóm màu

| Nhóm | Mô tả |
|------|-------|
| `color.brand.*` | Màu thương hiệu chính |
| `color.neutral.*` | Thang xám từ 0 (trắng) đến 900 (đen) |
| `color.semantic.*` | Màu trạng thái: success, error, warning, info |
| `color.surface.*` | Màu nền: background, card, overlay |
| `color.text.*` | Màu chữ |
| `color.border.*` | Màu viền |

### Ví dụ: Đổi màu primary từ xanh sang đỏ
```json
"primary": { "$value": "#E53935" }
```

---

## Typography — Cách chỉnh font

### Đổi font chữ
```json
"fontFamily": {
  "sans": { "$value": "Nunito" }   ← Đổi tên font ở đây
}
```
> ⚠️ Font phải được thêm vào `pubspec.yaml` và file font phải có trong `assets/fonts/`

### Chỉnh cỡ chữ, độ đậm
```json
"headline-large": {
  "$value": {
    "size": 32,       ← Cỡ chữ (px)
    "weight": 700,    ← Độ đậm: 400=regular, 600=semibold, 700=bold
    "height": 1.25,   ← Line height (1.25 = 125%)
    "letterSpacing": 0
  }
}
```

---

## Spacing — Khoảng cách

Scale từ s0 đến s15, đơn vị logical pixel:
```
s2=4, s4=8, s5=12, s6=16, s7=20, s8=24, s9=32, s10=40, s11=48...
```

---

## Components — Cách config từng widget

### Button
```json
"button": {
  "variant": {
    "filled": {
      "background": "#1A73E8",      ← Màu nền button
      "foreground": "#FFFFFF",      ← Màu chữ/icon
      "radius": "{radius.md}"       ← Bo góc (dùng reference)
    }
  }
}
```

> **Token Reference** `{radius.md}` nghĩa là lấy giá trị từ `radius.md` trong tokens.json  
> Bạn có thể ghi trực tiếp: `"radius": 12` thay vì `"{radius.md}"`

### Chú ý phần `"actions"`
```json
"actions": {
  "$description": "DEV: Implement these callbacks",
  "onPressed": "() => __DEV_ACTION__"
}
```
Phần này chỉ để **ghi chú cho dev**, bạn không cần sửa.

---

## Figma Integration

### Cách sync với Figma

Nếu bạn dùng **Figma Variables**, dev có thể sync 2 chiều:

**Từ Figma → app** (Figma là nguồn sự thật):
```bash
export FIGMA_TOKEN="figd_xxxx"    # Lấy từ Figma Settings > Access tokens
export FIGMA_FILE_ID="xxxx"       # Lấy từ URL figma.com/file/{ID}/...
dart run tools/figma_sync.dart pull
```

**Từ app → Figma** (khi bạn edit JSON):
```bash
dart run tools/figma_sync.dart push
```

### Figma Variables naming convention
Để sync hoạt động, Figma Variables cần đặt tên theo pattern:
```
Collection: Colors    → Variable: brand/primary
Collection: Spacing   → Variable: s6
Collection: Typography → Variable: body-large
```

### Dùng Claude Code MCP Figma
Nếu bạn đã cài Figma MCP trong Claude Code, chỉ cần nói:
> "Sync design tokens từ Figma file của tôi sang Flutter"

Claude sẽ tự chạy `figma_sync.dart pull` và `generate_tokens.dart` cho bạn.

---

## Checklist khi update Design System

- [ ] Sửa `tokens.json` hoặc `components.json`
- [ ] Báo dev hoặc tự chạy: `dart run tools/generate_tokens.dart`
- [ ] Mở app xem catalog: màn hình đầu tiên khi chạy app
- [ ] Verify từng component trong catalog screen
- [ ] Nếu dùng Figma: chạy `figma_sync.dart push` để sync lên Figma

---

## Catalog Screen

Khi chạy app (`flutter run`), màn hình đầu tiên là **Design Catalog** — bạn có thể xem tất cả components với đúng style đang áp dụng.
