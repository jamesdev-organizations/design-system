import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogAvatarsScreen extends StatelessWidget {
  const CatalogAvatarsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Avatars',
      searchHint: 'Search size, type...',
      entries: [
        CatalogEntry(
          name:        'Initials — All Sizes',
          description: 'DSAvatar.initials() — extracts initials from full name',
          tags:        ['initials', 'text', 'size', 'xs sm md lg xl'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s5, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              _Labeled(label: 'xs (24)', child: DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.xs)),
              _Labeled(label: 'sm (32)', child: DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.sm)),
              _Labeled(label: 'md (40)', child: DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.md)),
              _Labeled(label: 'lg (56)', child: DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.lg)),
              _Labeled(label: 'xl (72)', child: DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.xl)),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Icon Fallback',
          description: 'DSAvatar.icon() — default icon when no image/name',
          tags:        ['icon', 'fallback', 'default'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s5, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              DSAvatar.icon(size: DSAvatarSize.sm),
              DSAvatar.icon(size: DSAvatarSize.md),
              DSAvatar.icon(icon: Icons.business,    size: DSAvatarSize.md),
              DSAvatar.icon(icon: Icons.store,       size: DSAvatarSize.md),
              DSAvatar.icon(icon: Icons.support_agent, size: DSAvatarSize.md),
              DSAvatar.icon(size: DSAvatarSize.lg),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Network Image',
          description: 'DSAvatar.network() — loads from URL with fallback',
          tags:        ['network', 'image', 'url', 'photo'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s5, runSpacing: DSSpacing.s4,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              DSAvatar.network(url: 'https://i.pravatar.cc/150?img=1', size: DSAvatarSize.sm),
              DSAvatar.network(url: 'https://i.pravatar.cc/150?img=2', size: DSAvatarSize.md),
              DSAvatar.network(url: 'https://i.pravatar.cc/150?img=3', size: DSAvatarSize.lg),
              DSAvatar.network(url: 'https://broken-url.xyz/img.jpg', size: DSAvatarSize.md), // fallback demo
            ],
          ),
        ),
        CatalogEntry(
          name:        'With Border',
          description: 'showBorder: true — white border for stacking avatars',
          tags:        ['border', 'stack', 'group'],
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Avatar group (stacked):', style: DSTextStyle.labelMedium.copyWith(color: DSColors.textSecondary)),
              SizedBox(height: DSSpacing.s4),
              SizedBox(
                height: 44,
                child: Stack(
                  children: List.generate(5, (i) => Positioned(
                    left: i * 28.0,
                    child: DSAvatar.initials(
                      name:       'User ${i + 1}',
                      size:       DSAvatarSize.md,
                      showBorder: true,
                    ),
                  )),
                ),
              ),
              SizedBox(height: DSSpacing.s6),
              Text('Single with border:', style: DSTextStyle.labelMedium.copyWith(color: DSColors.textSecondary)),
              SizedBox(height: DSSpacing.s4),
              DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.lg, showBorder: true),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Tappable Avatar',
          description: 'onTap makes avatar interactive',
          tags:        ['tap', 'interactive', 'navigation', 'profile'],
          builder: (ctx) => Row(
            children: [
              DSAvatar.initials(
                name:  'James Dev',
                size:  DSAvatarSize.md,
                onTap: () => ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('Avatar tapped → navigate to profile'), behavior: SnackBarBehavior.floating),
                ),
              ),
              SizedBox(width: DSSpacing.s4),
              Text('Tap the avatar', style: DSTextStyle.bodyMedium.copyWith(color: DSColors.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        child,
        SizedBox(height: DSSpacing.s2),
        Text(label, style: DSTextStyle.labelSmall.copyWith(color: DSColors.textSecondary), textAlign: TextAlign.center),
      ],
    );
  }
}
