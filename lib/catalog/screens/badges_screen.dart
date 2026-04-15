import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogBadgesScreen extends StatelessWidget {
  const CatalogBadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Badges',
      searchHint: 'Search variant, type...',
      entries: [
        CatalogEntry(
          name:        'Variants',
          description: 'neutral · primary · success · error · warning',
          tags:        ['variant', 'color', 'status'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: const [
              DSBadge(label: 'Default'),
              DSBadge(label: 'Primary', variant: DSBadgeVariant.primary),
              DSBadge(label: 'Success', variant: DSBadgeVariant.success),
              DSBadge(label: 'Error',   variant: DSBadgeVariant.error),
              DSBadge(label: 'Warning', variant: DSBadgeVariant.warning),
            ],
          ),
        ),
        CatalogEntry(
          name:        'With Leading Icon',
          description: 'leadingIcon adds a small icon before the label',
          tags:        ['icon', 'leading'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: const [
              DSBadge(label: 'New',       variant: DSBadgeVariant.primary, leadingIcon: Icons.star),
              DSBadge(label: 'Verified',  variant: DSBadgeVariant.success, leadingIcon: Icons.check),
              DSBadge(label: 'Urgent',    variant: DSBadgeVariant.error,   leadingIcon: Icons.warning_amber),
              DSBadge(label: 'Scheduled', variant: DSBadgeVariant.warning, leadingIcon: Icons.schedule),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Notification Count',
          description: 'DSBadge.count() — auto shows "99+" for large numbers',
          tags:        ['count', 'notification', 'number', 'counter'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s6, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DSBadge.count(count: 1),
              DSBadge.count(count: 9),
              DSBadge.count(count: 12),
              DSBadge.count(count: 99),
              DSBadge.count(count: 100),
              DSBadge.count(count: 999),
              DSBadge.count(count: 5, variant: DSBadgeVariant.primary),
              DSBadge.count(count: 3, variant: DSBadgeVariant.warning),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Dot Indicator',
          description: 'DSBadge.dot() — small status dot without text',
          tags:        ['dot', 'indicator', 'status', 'online'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s8, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _DotRow(label: 'Online',     variant: DSBadgeVariant.success),
              _DotRow(label: 'Away',       variant: DSBadgeVariant.warning),
              _DotRow(label: 'Offline',    variant: DSBadgeVariant.neutral),
              _DotRow(label: 'Busy',       variant: DSBadgeVariant.error),
            ],
          ),
        ),
        CatalogEntry(
          name:        'On Avatar',
          description: 'Badge overlaid on avatar for notifications',
          tags:        ['avatar', 'notification', 'overlay', 'badge on avatar'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s8, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              _AvatarWithBadge(count: 3,   size: DSAvatarSize.md),
              _AvatarWithBadge(count: 12,  size: DSAvatarSize.lg),
              _AvatarWithBadge(count: 0,   size: DSAvatarSize.md, isOnline: true),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Tappable Badge',
          description: 'onTap makes badge act as a filter chip',
          tags:        ['tap', 'interactive', 'filter', 'chip'],
          builder: (ctx) => Wrap(
            spacing: DSSpacing.s3, runSpacing: DSSpacing.s3,
            children: ['Flutter', 'Dart', 'Firebase', 'REST API', 'BLoC']
                .map((tag) => DSBadge(
                      label:   tag,
                      variant: DSBadgeVariant.primary,
                      onTap:   () => ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text('Filter: $tag'), duration: DSDuration.fast),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _DotRow extends StatelessWidget {
  const _DotRow({required this.label, required this.variant});
  final String         label;
  final DSBadgeVariant variant;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DSBadge.dot(variant: variant),
        SizedBox(width: DSSpacing.s2),
        Text(label, style: DSTextStyle.bodySmall),
      ],
    );
  }
}

class _AvatarWithBadge extends StatelessWidget {
  const _AvatarWithBadge({required this.count, required this.size, this.isOnline = false});
  final int          count;
  final DSAvatarSize size;
  final bool         isOnline;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        DSAvatar.initials(name: 'James Dev', size: size),
        Positioned(
          top:   -4,
          right: -4,
          child: isOnline
              ? DSBadge.dot(variant: DSBadgeVariant.success)
              : DSBadge.count(count: count),
        ),
      ],
    );
  }
}
