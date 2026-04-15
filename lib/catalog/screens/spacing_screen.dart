import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogSpacingScreen extends StatelessWidget {
  const CatalogSpacingScreen({super.key});

  static final _steps = [
    ('s0',  DSSpacing.s0,  0.0),
    ('s1',  DSSpacing.s1,  2.0),
    ('s2',  DSSpacing.s2,  4.0),
    ('s3',  DSSpacing.s3,  6.0),
    ('s4',  DSSpacing.s4,  8.0),
    ('s5',  DSSpacing.s5,  12.0),
    ('s6',  DSSpacing.s6,  16.0),
    ('s7',  DSSpacing.s7,  20.0),
    ('s8',  DSSpacing.s8,  24.0),
    ('s9',  DSSpacing.s9,  32.0),
    ('s10', DSSpacing.s10, 40.0),
    ('s11', DSSpacing.s11, 48.0),
    ('s12', DSSpacing.s12, 56.0),
    ('s13', DSSpacing.s13, 64.0),
    ('s14', DSSpacing.s14, 80.0),
    ('s15', DSSpacing.s15, 96.0),
  ];

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Spacing',
      searchHint: 'Search token name or value...',
      entries: [
        CatalogEntry(
          name:        'Scale',
          description: 'All 16 spacing tokens — horizontal bars show scale',
          tags:        ['scale', 'all', 'padding', 'margin', 'gap'],
          builder: (_) => Column(
            children: _steps.map((s) {
              final name  = s.$1;
              final value = s.$3;
              return Padding(
                padding: EdgeInsets.only(bottom: DSSpacing.s3),
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(
                        'DSSpacing.$name',
                        style: DSTextStyle.monoMedium.copyWith(fontSize: 11, color: DSColors.textSecondary),
                      ),
                    ),
                    SizedBox(width: DSSpacing.s4),
                    SizedBox(
                      width: 40,
                      child: Text(
                        '${value.toInt()}px',
                        style: DSTextStyle.bodySmall.copyWith(color: DSColors.textDisabled),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    SizedBox(width: DSSpacing.s4),
                    if (value > 0)
                      Container(
                        width:  value,
                        height: 16,
                        decoration: BoxDecoration(
                          color:        DSColors.brandPrimary.withValues(alpha: 0.7),
                          borderRadius: DSRadius.xsAll,
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        CatalogEntry(
          name:        'Common Padding Usage',
          description: 'Most-used padding patterns',
          tags:        ['padding', 'usage', 'example', 'common'],
          builder: (_) => Column(
            children: [
              _PaddingExample(token: 'DSSpacing.s4 (8px)',  value: DSSpacing.s4,  label: 'Dense — icon gap, small item padding'),
              SizedBox(height: DSSpacing.s4),
              _PaddingExample(token: 'DSSpacing.s5 (12px)', value: DSSpacing.s5,  label: 'Compact — list items, chips'),
              SizedBox(height: DSSpacing.s4),
              _PaddingExample(token: 'DSSpacing.s6 (16px)', value: DSSpacing.s6,  label: 'Default — screen padding, card padding'),
              SizedBox(height: DSSpacing.s4),
              _PaddingExample(token: 'DSSpacing.s8 (24px)', value: DSSpacing.s8,  label: 'Comfortable — section gaps'),
              SizedBox(height: DSSpacing.s4),
              _PaddingExample(token: 'DSSpacing.s9 (32px)', value: DSSpacing.s9,  label: 'Spacious — page-level padding'),
            ],
          ),
        ),
        CatalogEntry(
          name:        'SizedBox Gap Pattern',
          description: 'Use SizedBox with DSSpacing instead of Padding for gaps',
          tags:        ['gap', 'sizedbox', 'column', 'row'],
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 1, color: DSColors.brandPrimary),
              Container(
                color:   DSColors.brandPrimaryLight.withValues(alpha: 0.5),
                height:  DSSpacing.s3,
                child:   Center(child: Text('s3 = 6px gap', style: DSTextStyle.labelSmall.copyWith(fontSize: 9))),
              ),
              Container(height: 1, color: DSColors.brandPrimary),
              Container(height: DSSpacing.s6, color: Colors.transparent),
              Container(height: 1, color: DSColors.semanticSuccess),
              Container(
                color:  DSColors.semanticSuccessLight,
                height: DSSpacing.s6,
                child:  Center(child: Text('s6 = 16px gap', style: DSTextStyle.labelSmall.copyWith(fontSize: 9))),
              ),
              Container(height: 1, color: DSColors.semanticSuccess),
              Container(height: DSSpacing.s6, color: Colors.transparent),
              Container(height: 1, color: DSColors.semanticWarning),
              Container(
                color:  DSColors.semanticWarningLight,
                height: DSSpacing.s9,
                child:  Center(child: Text('s9 = 32px gap', style: DSTextStyle.labelSmall.copyWith(fontSize: 9))),
              ),
              Container(height: 1, color: DSColors.semanticWarning),
            ],
          ),
        ),
      ],
    );
  }
}

class _PaddingExample extends StatelessWidget {
  const _PaddingExample({required this.token, required this.value, required this.label});
  final String token;
  final double value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(token, style: DSTextStyle.monoMedium.copyWith(fontSize: 11, color: DSColors.textSecondary)),
        SizedBox(height: DSSpacing.s2),
        Container(
          decoration: BoxDecoration(
            border:       Border.all(color: DSColors.brandPrimary.withValues(alpha: 0.3), style: BorderStyle.solid),
            borderRadius: DSRadius.smAll,
          ),
          child: Padding(
            padding: EdgeInsets.all(value),
            child: Container(
              height:     20,
              decoration: BoxDecoration(color: DSColors.brandPrimaryLight, borderRadius: DSRadius.xsAll),
              child: Center(child: Text(label, style: DSTextStyle.labelSmall.copyWith(color: DSColors.brandPrimary))),
            ),
          ),
        ),
      ],
    );
  }
}
