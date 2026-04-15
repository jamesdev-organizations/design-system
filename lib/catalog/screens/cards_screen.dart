import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogCardsScreen extends StatelessWidget {
  const CatalogCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Cards',
      searchHint: 'Search card type...',
      entries: [
        CatalogEntry(
          name:        'Elevated Card',
          description: 'Raised with shadow — default card style',
          tags:        ['elevated', 'shadow', 'raised'],
          builder: (_) => const DSCard(
            variant: DSCardVariant.elevated,
            child:   _SampleCardContent(title: 'Elevated Card', subtitle: 'Has shadow · DSCardVariant.elevated'),
          ),
        ),
        CatalogEntry(
          name:        'Outlined Card',
          description: 'Flat with border — for lists and grids',
          tags:        ['outlined', 'border', 'flat'],
          builder: (_) => const DSCard(
            variant: DSCardVariant.outlined,
            child:   _SampleCardContent(title: 'Outlined Card', subtitle: 'Has border · DSCardVariant.outlined'),
          ),
        ),
        CatalogEntry(
          name:        'Filled Card',
          description: 'Flat with background — subtle container',
          tags:        ['filled', 'flat', 'background'],
          builder: (_) => const DSCard(
            variant: DSCardVariant.filled,
            child:   _SampleCardContent(title: 'Filled Card', subtitle: 'No shadow or border · DSCardVariant.filled'),
          ),
        ),
        CatalogEntry(
          name:        'Tappable Card',
          description: 'onTap makes card interactive with ripple',
          tags:        ['tap', 'interactive', 'ripple', 'navigate'],
          builder: (ctx) => DSCard(
            variant: DSCardVariant.elevated,
            onTap:   () => ScaffoldMessenger.of(ctx).showSnackBar(
              const SnackBar(content: Text('Card tapped!'), behavior: SnackBarBehavior.floating),
            ),
            child: const Row(
              children: [
                _SampleCardContent(title: 'Tappable Card', subtitle: 'Tap to see ripple effect'),
                Spacer(),
                Icon(Icons.chevron_right, color: DSColors.textSecondary),
              ],
            ),
          ),
        ),
        CatalogEntry(
          name:        'Product Card',
          description: 'Real-world example — image + title + price + badge',
          tags:        ['product', 'ecommerce', 'image', 'example'],
          builder: (ctx) => Row(
            children: [
              Expanded(child: _ProductCard(title: 'Nike Air Max 90', price: '\$129', badge: 'Sale', onTap: () {})),
              SizedBox(width: DSSpacing.s4),
              Expanded(child: _ProductCard(title: 'Adidas Ultra Boost', price: '\$180', onTap: () {})),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Profile / Info Card',
          description: 'User profile card with avatar + stats',
          tags:        ['profile', 'user', 'info', 'stats'],
          builder: (_) => DSCard(
            variant: DSCardVariant.outlined,
            child: Column(
              children: [
                Row(
                  children: [
                    DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.lg),
                    SizedBox(width: DSSpacing.s5),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('James Dev', style: DSTextStyle.titleMedium),
                          SizedBox(height: DSSpacing.s1),
                          Text('Flutter Engineer', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
                          SizedBox(height: DSSpacing.s3),
                          const DSBadge(label: 'Pro', variant: DSBadgeVariant.primary),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: DSSpacing.s5),
                const Divider(height: 1),
                SizedBox(height: DSSpacing.s5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(value: '128', label: 'Projects'),
                    _StatItem(value: '2.4k', label: 'Followers'),
                    _StatItem(value: '340', label: 'Following'),
                  ],
                ),
              ],
            ),
          ),
        ),
        CatalogEntry(
          name:        'Custom Padding',
          description: 'padding prop overrides the default card padding',
          tags:        ['padding', 'custom', 'compact', 'dense'],
          builder: (_) => Column(
            children: [
              DSCard(
                variant: DSCardVariant.outlined,
                padding: EdgeInsets.symmetric(horizontal: DSSpacing.s4, vertical: DSSpacing.s3),
                child:   Row(
                  children: [
                    Icon(Icons.info_outline, color: DSColors.semanticInfo, size: DSIconSize.sm),
                    SizedBox(width: DSSpacing.s3),
                    Expanded(child: Text('Compact card with reduced padding', style: DSTextStyle.bodySmall)),
                  ],
                ),
              ),
              SizedBox(height: DSSpacing.s4),
              DSCard(
                variant: DSCardVariant.filled,
                padding: EdgeInsets.all(DSSpacing.s9),
                child:   Center(
                  child: Text('Extra padding card', style: DSTextStyle.bodyMedium.copyWith(color: DSColors.textSecondary)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SampleCardContent extends StatelessWidget {
  const _SampleCardContent({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,    style: DSTextStyle.titleSmall),
        SizedBox(height: DSSpacing.s2),
        Text(subtitle, style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.title, required this.price, this.badge, required this.onTap});
  final String    title;
  final String    price;
  final String?   badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DSCard(
      variant: DSCardVariant.outlined,
      onTap:   onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height:       120,
                decoration: BoxDecoration(
                  color:        DSColors.surfaceSurface2,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(DSRadius.lg)),
                ),
                child: Center(child: Icon(Icons.image_outlined, size: DSIconSize.xl, color: DSColors.neutral300)),
              ),
              if (badge != null)
                Positioned(
                  top:  DSSpacing.s3,
                  left: DSSpacing.s3,
                  child: DSBadge(label: badge!, variant: DSBadgeVariant.error),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(DSSpacing.s4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: DSTextStyle.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                SizedBox(height: DSSpacing.s2),
                Text(price, style: DSTextStyle.titleSmall.copyWith(color: DSColors.brandPrimary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: DSTextStyle.titleMedium),
        SizedBox(height: DSSpacing.s1),
        Text(label, style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
      ],
    );
  }
}
