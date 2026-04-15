import 'package:flutter/material.dart';
import '../design_system.dart';
import 'screens/avatars_screen.dart';
import 'screens/badges_screen.dart';
import 'screens/bottom_sheets_screen.dart';
import 'screens/buttons_screen.dart';
import 'screens/cards_screen.dart';
import 'screens/colors_screen.dart';
import 'screens/dialogs_screen.dart';
import 'screens/inputs_screen.dart';
import 'screens/shadows_screen.dart';
import 'screens/spacing_screen.dart';
import 'screens/typography_screen.dart';
import 'widgets/catalog_search_bar.dart';

// ── Catalog entry model ────────────────────────────────────────────────────

class _Category {
  _Category({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.count,
    required this.destination,
    this.tags = const [],
  });

  final String   id;
  final String   title;
  final String   subtitle;
  final IconData icon;
  final Color    color;
  final String   count;
  final Widget   destination;
  final List<String> tags;

  bool matches(String query) {
    if (query.isEmpty) return true;
    final q = query.toLowerCase();
    return title.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q) ||
        tags.any((t) => t.toLowerCase().contains(q));
  }
}

// ── All catalog categories ─────────────────────────────────────────────────

final _categories = [
  _Category(
    id:          'colors',
    title:       'Colors',
    subtitle:    'Brand · Semantic · Text · Surface',
    icon:        Icons.palette_outlined,
    color:       DSColors.brandPrimary,
    count:       '36 tokens',
    tags:        ['color', 'palette', 'brand', 'semantic', 'neutral'],
    destination: CatalogColorsScreen(),
  ),
  _Category(
    id:          'typography',
    title:       'Typography',
    subtitle:    'Display · Headline · Title · Body · Label',
    icon:        Icons.text_fields,
    color:       Color(0xFF6200EE),
    count:       '16 styles',
    tags:        ['font', 'text', 'type', 'headline', 'body', 'label'],
    destination: CatalogTypographyScreen(),
  ),
  _Category(
    id:          'buttons',
    title:       'Buttons',
    subtitle:    'Filled · Outlined · Ghost · Destructive',
    icon:        Icons.smart_button_outlined,
    color:       DSColors.brandSecondary,
    count:       '4 variants · 3 sizes',
    tags:        ['button', 'cta', 'action', 'filled', 'outlined', 'ghost'],
    destination: CatalogButtonsScreen(),
  ),
  _Category(
    id:          'inputs',
    title:       'Inputs',
    subtitle:    'Text · Password · Textarea · Prefix/Suffix',
    icon:        Icons.input_outlined,
    color:       Color(0xFF0097A7),
    count:       '10 variants',
    tags:        ['input', 'text field', 'form', 'password', 'textarea'],
    destination: CatalogInputsScreen(),
  ),
  _Category(
    id:          'badges',
    title:       'Badges',
    subtitle:    'Status · Count · Dot · Tappable',
    icon:        Icons.label_outline,
    color:       DSColors.semanticError,
    count:       '5 variants',
    tags:        ['badge', 'chip', 'tag', 'status', 'notification', 'count'],
    destination: CatalogBadgesScreen(),
  ),
  _Category(
    id:          'avatars',
    title:       'Avatars',
    subtitle:    'Initials · Network · Icon · Stack',
    icon:        Icons.account_circle_outlined,
    color:       Color(0xFFE91E63),
    count:       '5 sizes · 3 types',
    tags:        ['avatar', 'profile', 'image', 'initials', 'user'],
    destination: CatalogAvatarsScreen(),
  ),
  _Category(
    id:          'cards',
    title:       'Cards',
    subtitle:    'Elevated · Outlined · Filled · Product',
    icon:        Icons.crop_portrait_outlined,
    color:       Color(0xFF795548),
    count:       '3 variants',
    tags:        ['card', 'container', 'surface', 'elevated', 'outlined'],
    destination: CatalogCardsScreen(),
  ),
  _Category(
    id:          'spacing',
    title:       'Spacing',
    subtitle:    'Scale · Padding · Gap patterns',
    icon:        Icons.space_bar,
    color:       Color(0xFF009688),
    count:       '16 steps',
    tags:        ['spacing', 'padding', 'margin', 'gap', 'layout'],
    destination: CatalogSpacingScreen(),
  ),
  _Category(
    id:          'shadows',
    title:       'Shadows & Radius',
    subtitle:    'Elevation · Border radius scale',
    icon:        Icons.layers_outlined,
    color:       Color(0xFF607D8B),
    count:       '5 shadows · 8 radii',
    tags:        ['shadow', 'elevation', 'radius', 'border', 'rounded'],
    destination: CatalogShadowsScreen(),
  ),
  _Category(
    id:          'dialogs',
    title:       'Dialogs',
    subtitle:    'Confirm · Alert · Destructive · Custom',
    icon:        Icons.open_in_new_outlined,
    color:       Color(0xFFFF5722),
    count:       '4 types',
    tags:        ['dialog', 'modal', 'alert', 'confirm', 'popup'],
    destination: CatalogDialogsScreen(),
  ),
  _Category(
    id:          'bottom_sheets',
    title:       'Bottom Sheets',
    subtitle:    'Basic · Subtitle · Non-dismissible · Sort',
    icon:        Icons.expand_less,
    color:       Color(0xFF3F51B5),
    count:       '5 types',
    tags:        ['bottom sheet', 'modal', 'drawer', 'sort', 'filter'],
    destination: CatalogBottomSheetsScreen(),
  ),
];

// ── Home Screen ────────────────────────────────────────────────────────────

/// Design System Catalog — Home Screen
///
/// Shows all component categories with search.
/// Tap a category card to explore its detail screen.
class DesignCatalog extends StatefulWidget {
  const DesignCatalog({super.key});

  @override
  State<DesignCatalog> createState() => _DesignCatalogState();
}

class _DesignCatalogState extends State<DesignCatalog> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_Category> get _filtered =>
      _categories.where((c) => c.matches(_query)).toList();

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: DSColors.surfaceBackground,
      body: CustomScrollView(
        slivers: [
          // ── SliverAppBar — sticky header with search ─────────────────────
          SliverAppBar(
            pinned:            true,
            floating:          true,
            snap:              true,
            backgroundColor:   DSColors.surfaceBackground,
            elevation:         0,
            scrolledUnderElevation: 1,
            expandedHeight:    160,
            collapsedHeight:   kToolbarHeight,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: Padding(
                padding: EdgeInsets.fromLTRB(DSSpacing.s6, 56, DSSpacing.s6, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36, height: 36,
                          decoration: BoxDecoration(
                            color:        DSColors.brandPrimary,
                            borderRadius: DSRadius.smAll,
                          ),
                          child: Icon(Icons.design_services, color: DSColors.textOnPrimary, size: DSIconSize.sm),
                        ),
                        SizedBox(width: DSSpacing.s4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Design System', style: DSTextStyle.titleLarge),
                            Text('BIZ · ${_categories.length} categories', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
                color: DSColors.surfaceBackground,
                padding: EdgeInsets.fromLTRB(DSSpacing.s6, 0, DSSpacing.s6, DSSpacing.s4),
                child: CatalogSearchBar(
                  controller: _search,
                  hint:       'Search components, colors, typography...',
                  onChanged:  (v) => setState(() => _query = v),
                ),
              ),
            ),
          ),

          // ── Results count ─────────────────────────────────────────────────
          if (_query.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(DSSpacing.s6, DSSpacing.s4, DSSpacing.s6, 0),
              sliver: SliverToBoxAdapter(
                child: Text(
                  '${filtered.length} result${filtered.length == 1 ? '' : 's'} for "$_query"',
                  style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary),
                ),
              ),
            ),

          // ── Grid ──────────────────────────────────────────────────────────
          filtered.isEmpty
              ? SliverFillRemaining(child: _EmptySearch(query: _query))
              : SliverPadding(
                  padding: EdgeInsets.fromLTRB(DSSpacing.s6, DSSpacing.s5, DSSpacing.s6, DSSpacing.s11),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:    2,
                      mainAxisSpacing:   DSSpacing.s4,
                      crossAxisSpacing:  DSSpacing.s4,
                      childAspectRatio:  1.1,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _CategoryCard(category: filtered[i]),
                      childCount: filtered.length,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

// ── Category Card ──────────────────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});
  final _Category category;

  @override
  Widget build(BuildContext context) {
    return DSCard(
      variant: DSCardVariant.outlined,
      padding: EdgeInsets.zero,
      onTap: () => Navigator.push(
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
      ),
      child: Padding(
        padding: EdgeInsets.all(DSSpacing.s5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon badge ─────────────────────────────────────────────────
            Container(
              width:  40,
              height: 40,
              decoration: BoxDecoration(
                color:        category.color.withValues(alpha: 0.12),
                borderRadius: DSRadius.smAll,
              ),
              child: Icon(category.icon, color: category.color, size: DSIconSize.md),
            ),
            const Spacer(),
            // ── Title ──────────────────────────────────────────────────────
            Text(
              category.title,
              style: DSTextStyle.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: DSSpacing.s2),
            Text(
              category.subtitle,
              style:    DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: DSSpacing.s3),
            // ── Count badge ────────────────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Text(
                    category.count,
                    style: DSTextStyle.labelSmall.copyWith(
                      color: category.color,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.chevron_right, color: DSColors.neutral300, size: DSIconSize.sm),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Empty state ────────────────────────────────────────────────────────────

class _EmptySearch extends StatelessWidget {
  const _EmptySearch({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(DSSpacing.s9),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64, height: 64,
              decoration: BoxDecoration(
                color:  DSColors.neutral100,
                shape:  BoxShape.circle,
              ),
              child: Icon(Icons.search_off, size: DSIconSize.lg, color: DSColors.neutral400),
            ),
            SizedBox(height: DSSpacing.s6),
            Text('No results found', style: DSTextStyle.titleMedium),
            SizedBox(height: DSSpacing.s3),
            Text(
              'Nothing matched "$query"\nTry searching for colors, buttons, or typography',
              style:     DSTextStyle.bodyMedium.copyWith(color: DSColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
