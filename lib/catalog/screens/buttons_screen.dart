import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogButtonsScreen extends StatelessWidget {
  const CatalogButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Buttons',
      searchHint: 'Search variant, size...',
      entries: [
        // ── Variants ────────────────────────────────────────────────────────
        CatalogEntry(
          name:        'Filled',
          description: 'Primary action — highest emphasis',
          tags:        ['filled', 'primary', 'variant'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(label: 'Small',  size: DSButtonSize.sm, onPressed: () {}),
              DSButton(label: 'Medium', size: DSButtonSize.md, onPressed: () {}),
              DSButton(label: 'Large',  size: DSButtonSize.lg, onPressed: () {}),
              const DSButton(label: 'Disabled'),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Outlined',
          description: 'Secondary action — medium emphasis',
          tags:        ['outlined', 'secondary', 'variant'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(label: 'Small',  variant: DSButtonVariant.outlined, size: DSButtonSize.sm, onPressed: () {}),
              DSButton(label: 'Medium', variant: DSButtonVariant.outlined, size: DSButtonSize.md, onPressed: () {}),
              DSButton(label: 'Large',  variant: DSButtonVariant.outlined, size: DSButtonSize.lg, onPressed: () {}),
              const DSButton(label: 'Disabled', variant: DSButtonVariant.outlined),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Ghost',
          description: 'Tertiary action — low emphasis',
          tags:        ['ghost', 'text', 'low emphasis', 'variant'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(label: 'Small',  variant: DSButtonVariant.ghost, size: DSButtonSize.sm, onPressed: () {}),
              DSButton(label: 'Medium', variant: DSButtonVariant.ghost, size: DSButtonSize.md, onPressed: () {}),
              DSButton(label: 'Large',  variant: DSButtonVariant.ghost, size: DSButtonSize.lg, onPressed: () {}),
              const DSButton(label: 'Disabled', variant: DSButtonVariant.ghost),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Destructive',
          description: 'Dangerous / irreversible actions',
          tags:        ['destructive', 'delete', 'danger', 'red', 'variant'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(label: 'Small',  variant: DSButtonVariant.destructive, size: DSButtonSize.sm, onPressed: () {}),
              DSButton(label: 'Medium', variant: DSButtonVariant.destructive, size: DSButtonSize.md, onPressed: () {}),
              DSButton(label: 'Large',  variant: DSButtonVariant.destructive, size: DSButtonSize.lg, onPressed: () {}),
              const DSButton(label: 'Disabled', variant: DSButtonVariant.destructive),
            ],
          ),
        ),
        // ── With Icons ───────────────────────────────────────────────────────
        CatalogEntry(
          name:        'With Icons',
          description: 'Leading icon, trailing icon, icon-only',
          tags:        ['icon', 'leading', 'trailing'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DSButton(label: 'Add item',  leadingIcon: Icons.add,           onPressed: () {}),
              DSButton(label: 'Next',      trailingIcon: Icons.chevron_right, onPressed: () {}),
              DSButton(label: 'Download',  leadingIcon: Icons.download,
                       variant: DSButtonVariant.outlined, onPressed: () {}),
              DSButton.icon(leadingIcon: Icons.favorite,    onPressed: () {}),
              DSButton.icon(leadingIcon: Icons.share,
                            variant: DSButtonVariant.outlined, onPressed: () {}),
              DSButton.icon(leadingIcon: Icons.delete,
                            variant: DSButtonVariant.destructive, onPressed: () {}),
            ],
          ),
        ),
        // ── Loading state ────────────────────────────────────────────────────
        CatalogEntry(
          name:        'Loading State',
          description: 'isLoading: true shows spinner instead of label',
          tags:        ['loading', 'spinner', 'async'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(label: 'Saving...',   isLoading: true, onPressed: () {}),
              DSButton(label: 'Uploading...',isLoading: true, variant: DSButtonVariant.outlined, onPressed: () {}),
            ],
          ),
        ),
        // ── Full width ───────────────────────────────────────────────────────
        CatalogEntry(
          name:        'Full Width',
          description: 'isFullWidth: true — stretches to parent width',
          tags:        ['full width', 'block', 'stretch'],
          builder: (_) => Column(
            children: [
              DSButton(label: 'Continue', isFullWidth: true, trailingIcon: Icons.arrow_forward, onPressed: () {}),
              SizedBox(height: DSSpacing.s4),
              DSButton(label: 'Cancel', isFullWidth: true, variant: DSButtonVariant.ghost, onPressed: () {}),
            ],
          ),
        ),
      ],
    );
  }
}
