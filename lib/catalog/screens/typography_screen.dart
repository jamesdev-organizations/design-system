import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogTypographyScreen extends StatelessWidget {
  const CatalogTypographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Typography',
      searchHint: 'Search style name, size...',
      entries: [
        _entry('displayLarge',   DSTextStyle.displayLarge,   '57px · 400',  ['display', 'hero']),
        _entry('displayMedium',  DSTextStyle.displayMedium,  '45px · 400',  ['display']),
        _entry('displaySmall',   DSTextStyle.displaySmall,   '36px · 400',  ['display']),
        _entry('headlineLarge',  DSTextStyle.headlineLarge,  '32px · 700',  ['headline', 'bold', 'page title']),
        _entry('headlineMedium', DSTextStyle.headlineMedium, '28px · 700',  ['headline', 'bold']),
        _entry('headlineSmall',  DSTextStyle.headlineSmall,  '24px · 600',  ['headline', 'semibold']),
        _entry('titleLarge',     DSTextStyle.titleLarge,     '22px · 600',  ['title', 'section']),
        _entry('titleMedium',    DSTextStyle.titleMedium,    '16px · 600',  ['title', 'card header']),
        _entry('titleSmall',     DSTextStyle.titleSmall,     '14px · 600',  ['title']),
        _entry('bodyLarge',      DSTextStyle.bodyLarge,      '16px · 400',  ['body', 'regular', 'content']),
        _entry('bodyMedium',     DSTextStyle.bodyMedium,     '14px · 400',  ['body', 'regular']),
        _entry('bodySmall',      DSTextStyle.bodySmall,      '12px · 400',  ['body', 'caption', 'helper']),
        _entry('labelLarge',     DSTextStyle.labelLarge,     '14px · 600',  ['label', 'button']),
        _entry('labelMedium',    DSTextStyle.labelMedium,    '12px · 600',  ['label', 'chip', 'tag']),
        _entry('labelSmall',     DSTextStyle.labelSmall,     '11px · 600',  ['label', 'badge']),
        _entry('monoMedium',     DSTextStyle.monoMedium,     '14px mono',   ['mono', 'code', 'otp']),
      ],
    );
  }

  CatalogEntry _entry(String name, TextStyle style, String meta, List<String> tags) {
    return CatalogEntry(
      name:        name,
      description: meta,
      tags:        tags,
      builder: (ctx) => GestureDetector(
        onTap: () {
          Clipboard.setData(ClipboardData(text: 'DSTextStyle.$name'));
          ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
            content:  Text('Copied: DSTextStyle.$name'),
            duration: DSDuration.slow,
            behavior: SnackBarBehavior.floating,
          ));
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meta column
            SizedBox(
              width: 90,
              child: Text(
                meta,
                style: DSTextStyle.monoMedium.copyWith(
                  fontSize: 11,
                  color:    DSColors.textSecondary,
                ),
              ),
            ),
            SizedBox(width: DSSpacing.s4),
            // Preview
            Expanded(
              child: Text(
                'The quick brown fox',
                style:   style,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
