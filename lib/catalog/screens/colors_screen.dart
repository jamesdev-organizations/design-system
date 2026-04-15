import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogColorsScreen extends StatelessWidget {
  const CatalogColorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Colors',
      searchHint: 'Search color name or hex...',
      entries: [
        _group('Brand', [
          ('brandPrimary',       DSColors.brandPrimary,       '#1A73E8', 'Main brand color'),
          ('brandPrimaryLight',  DSColors.brandPrimaryLight,  '#E8F0FE', 'Light variant'),
          ('brandPrimaryDark',   DSColors.brandPrimaryDark,   '#1557B0', 'Pressed state'),
          ('brandSecondary',     DSColors.brandSecondary,     '#34A853', 'Success green'),
          ('brandSecondaryLight',DSColors.brandSecondaryLight,'#E6F4EA', ''),
          ('brandTertiary',      DSColors.brandTertiary,      '#FBBC04', 'Warning yellow'),
          ('brandTertiaryLight', DSColors.brandTertiaryLight, '#FEF7E0', ''),
        ]),
        _group('Semantic', [
          ('semanticSuccess',      DSColors.semanticSuccess,      '#34A853', 'Success'),
          ('semanticSuccessLight', DSColors.semanticSuccessLight, '#E6F4EA', ''),
          ('semanticError',        DSColors.semanticError,        '#EA4335', 'Error / Danger'),
          ('semanticErrorLight',   DSColors.semanticErrorLight,   '#FCE8E6', ''),
          ('semanticWarning',      DSColors.semanticWarning,      '#FBBC04', 'Warning'),
          ('semanticWarningLight', DSColors.semanticWarningLight, '#FEF7E0', ''),
          ('semanticInfo',         DSColors.semanticInfo,         '#1A73E8', 'Info'),
          ('semanticInfoLight',    DSColors.semanticInfoLight,    '#E8F0FE', ''),
        ]),
        _group('Text', [
          ('textPrimary',   DSColors.textPrimary,   '#202124', 'Body text'),
          ('textSecondary', DSColors.textSecondary, '#5F6368', 'Subtitle / caption'),
          ('textDisabled',  DSColors.textDisabled,  '#BDC1C6', 'Disabled'),
          ('textOnPrimary', DSColors.textOnPrimary, '#FFFFFF',  'On colored bg'),
          ('textLink',      DSColors.textLink,      '#1A73E8', 'Hyperlinks'),
        ]),
        _group('Surface', [
          ('surfaceBackground', DSColors.surfaceBackground, '#FFFFFF',   'App background'),
          ('surfaceSurface1',   DSColors.surfaceSurface1,   '#F8F9FA',   'Card bg'),
          ('surfaceSurface2',   DSColors.surfaceSurface2,   '#F1F3F4',   'Modal bg'),
          ('surfaceOverlay',    DSColors.surfaceOverlay,    '#CC000000', 'Scrim 80%'),
        ]),
        _group('Border', [
          ('borderDefault',  DSColors.borderDefault,  '#DADCE0', 'Default border'),
          ('borderFocused',  DSColors.borderFocused,  '#1A73E8', 'Focused state'),
          ('borderError',    DSColors.borderError,    '#EA4335', 'Error state'),
          ('borderDisabled', DSColors.borderDisabled, '#E8EAED', 'Disabled state'),
        ]),
        _group('Neutral', [
          ('neutral0',   DSColors.neutral0,   '#FFFFFF', 'White'),
          ('neutral100', DSColors.neutral100, '#F1F3F4', ''),
          ('neutral200', DSColors.neutral200, '#E8EAED', ''),
          ('neutral300', DSColors.neutral300, '#DADCE0', ''),
          ('neutral400', DSColors.neutral400, '#BDC1C6', ''),
          ('neutral500', DSColors.neutral500, '#80868B', 'Mid gray'),
          ('neutral600', DSColors.neutral600, '#5F6368', ''),
          ('neutral700', DSColors.neutral700, '#3C4043', ''),
          ('neutral800', DSColors.neutral800, '#202124', ''),
          ('neutral900', DSColors.neutral900, '#000000', 'Black'),
        ]),
      ],
    );
  }

  CatalogEntry _group(String groupName, List<(String, Color, String, String)> items) {
    return CatalogEntry(
      name:        groupName,
      description: '${items.length} tokens',
      tags:        [groupName.toLowerCase()],
      builder: (_) => Wrap(
        spacing:    DSSpacing.s4,
        runSpacing: DSSpacing.s4,
        children:   items.map((item) => _Swatch(
          name:   item.$1,
          color:  item.$2,
          hex:    item.$3,
          desc:   item.$4,
        )).toList(),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color, required this.hex, required this.desc});
  final String name;
  final Color  color;
  final String hex;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: 'DSColors.$name'));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copied: DSColors.$name'),
            duration: DSDuration.slow,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            Container(
              width:  72,
              height: 56,
              decoration: BoxDecoration(
                color:        color,
                borderRadius: DSRadius.smAll,
                border:       Border.all(color: DSColors.borderDefault),
              ),
            ),
            SizedBox(height: DSSpacing.s2),
            Text(
              name,
              style:     DSTextStyle.labelSmall.copyWith(color: DSColors.textPrimary),
              textAlign: TextAlign.center,
              maxLines:  2,
              overflow:  TextOverflow.ellipsis,
            ),
            Text(
              hex,
              style:     DSTextStyle.monoMedium.copyWith(fontSize: 9, color: DSColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            if (desc.isNotEmpty)
              Text(
                desc,
                style:     DSTextStyle.bodySmall.copyWith(fontSize: 9, color: DSColors.textDisabled),
                textAlign: TextAlign.center,
                maxLines:  1,
                overflow:  TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
    );
  }
}
