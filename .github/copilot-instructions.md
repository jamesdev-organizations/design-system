# BIZ Design System — GitHub Copilot Instructions
# Auto-loaded bởi GitHub Copilot khi làm việc trong project này

You are a Flutter engineer working on the BIZ Design System project.

## Core principle
Always use design system tokens and widgets. Never hardcode visual values.

## Required import
```dart
import '../design_system.dart';
```

## DS Tokens (use these, never hardcode)

**Colors:** `DSColors.brandPrimary`, `DSColors.textSecondary`, `DSColors.surfaceBackground`, etc.
**Text styles:** `DSTextStyle.bodyLarge`, `DSTextStyle.titleMedium`, etc.
**Spacing:** `DSSpacing.s6` (=16px), `DSSpacing.s8` (=24px), etc.
**Radius:** `DSRadius.md` (=12), `DSRadius.mdAll` (=BorderRadius)
**Shadow:** `DSShadow.md`, `DSShadow.lg`
**Duration:** `DSDuration.normal` (=200ms)
**Icon size:** `DSIconSize.md` (=24px)

## DS Widgets (use these, not Flutter raw)

- Button → `DSButton(label:, variant:, onPressed:)`
- Input → `DSInput(label:, controller:, onChanged:, validator:)`
- Password → `DSPasswordInput(controller:, validator:)`
- Card → `DSCard(variant:, onTap:, child:)`
- Badge → `DSBadge(label:, variant:)` / `.count()` / `.dot()`
- Avatar → `DSAvatar.network/initials/icon(..., size:)`
- Bottom sheet → `DSBottomSheet.show(context:, child:)`
- Dialog → `DSDialog.confirm/alert(context:, title:)`

## Action slots pattern
When generating UI without logic, mark action slots clearly:
```dart
DSButton(
  label:     'Submit',
  onPressed: null,    // TODO(dev): implement submit action
)
```

## Never edit generated files
`lib/core/tokens/design_tokens.dart` is auto-generated.
To change visual values → edit `assets/design_tokens/tokens.json` → run:
```bash
dart run tools/generate_tokens.dart
```

## Catalog architecture

The catalog is multi-screen: **Home → Detail**.

**Home** (`lib/catalog/design_catalog.dart`):
- `DesignCatalog` with `SliverAppBar` + `SliverGrid` 2-column grid
- Each tile is a `_Category(id, title, subtitle, icon, color, count, tags, destination)`
- Navigation via `PageRouteBuilder` + `SlideTransition` + `DSDuration.normal`

**Detail** (`lib/catalog/screens/*.dart`):
```dart
CatalogDetailScaffold(
  title: 'Buttons',
  entries: [
    CatalogEntry(
      name: 'Filled',
      tags: ['filled', 'primary'],
      builder: (ctx) => DSButton(label: 'Label', onPressed: () {}),
    ),
  ],
)
```

**Rules:**
- Use single `_` for ALL unused lambda params: `(_, _, _) =>`, `(_, anim, _, child) =>`
- `builder: (ctx) =>` — use `ctx` when you need to show sheets/dialogs inside preview
- Private helper widgets go in the same screen file, not a separate file
- Register new screens in `_categories` list in `design_catalog.dart`
