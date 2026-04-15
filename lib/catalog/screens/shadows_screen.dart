import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogShadowsScreen extends StatelessWidget {
  const CatalogShadowsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Shadows & Radius',
      searchHint: 'Search shadow, radius...',
      entries: [
        CatalogEntry(
          name:        'Shadow Scale',
          description: 'DSShadow.none · sm · md · lg · xl',
          tags:        ['shadow', 'elevation', 'depth', 'box shadow'],
          builder: (_) => Column(
            children: [
              _ShadowBox(label: 'DSShadow.none', shadow: DSShadow.none),
              SizedBox(height: DSSpacing.s8),
              _ShadowBox(label: 'DSShadow.sm   blur:4 · y:1',  shadow: DSShadow.sm),
              SizedBox(height: DSSpacing.s8),
              _ShadowBox(label: 'DSShadow.md   blur:8 · y:2',  shadow: DSShadow.md),
              SizedBox(height: DSSpacing.s8),
              _ShadowBox(label: 'DSShadow.lg   blur:16 · y:4', shadow: DSShadow.lg),
              SizedBox(height: DSSpacing.s8),
              _ShadowBox(label: 'DSShadow.xl   blur:24 · y:8', shadow: DSShadow.xl),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Border Radius Scale',
          description: 'DSRadius.none → xs → sm → md → lg → xl → 2xl → full',
          tags:        ['radius', 'border', 'rounded', 'corner'],
          builder: (_) => Wrap(
            spacing: DSSpacing.s5, runSpacing: DSSpacing.s5,
            children: [
              _RadiusBox(label: 'none\n0px',   radius: DSRadius.none),
              _RadiusBox(label: 'xs\n4px',     radius: DSRadius.xs),
              _RadiusBox(label: 'sm\n8px',     radius: DSRadius.sm),
              _RadiusBox(label: 'md\n12px',    radius: DSRadius.md),
              _RadiusBox(label: 'lg\n16px',    radius: DSRadius.lg),
              _RadiusBox(label: 'xl\n24px',    radius: DSRadius.xl),
              _RadiusBox(label: 'r2xl\n32px',  radius: DSRadius.r2xl),
              _RadiusBox(label: 'full\npill',  radius: DSRadius.full),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Radius — Real Usage',
          description: 'How radius tokens look on actual components',
          tags:        ['radius', 'example', 'component'],
          builder: (_) => Column(
            children: [
              Row(
                children: [
                  Expanded(child: _RadiusCard(label: 'Button\nDSRadius.md (12)', radius: DSRadius.md, height: 44, color: DSColors.brandPrimary)),
                  SizedBox(width: DSSpacing.s4),
                  Expanded(child: _RadiusCard(label: 'Card\nDSRadius.lg (16)', radius: DSRadius.lg, height: 80, color: DSColors.surfaceSurface1, border: true)),
                ],
              ),
              SizedBox(height: DSSpacing.s4),
              Row(
                children: [
                  Expanded(child: _RadiusCard(label: 'Sheet\nDSRadius.xl (24)', radius: DSRadius.xl, height: 60, color: DSColors.surfaceBackground, border: true, topOnly: true)),
                  SizedBox(width: DSSpacing.s4),
                  Expanded(child: _RadiusCard(label: 'Badge\nDSRadius.full', radius: 999, height: 28, color: DSColors.brandPrimaryLight)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ShadowBox extends StatelessWidget {
  const _ShadowBox({required this.label, required this.shadow});
  final String          label;
  final List<BoxShadow> shadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      margin: EdgeInsets.symmetric(horizontal: DSSpacing.s8),
      decoration: BoxDecoration(
        color:        DSColors.surfaceBackground,
        borderRadius: DSRadius.smAll,
        boxShadow:    shadow,
      ),
      child: Center(
        child: Text(label, style: DSTextStyle.monoMedium.copyWith(fontSize: 11, color: DSColors.textSecondary)),
      ),
    );
  }
}

class _RadiusBox extends StatelessWidget {
  const _RadiusBox({required this.label, required this.radius});
  final String label;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width:  64,
          height: 64,
          decoration: BoxDecoration(
            color:        DSColors.brandPrimaryLight,
            border:       Border.all(color: DSColors.brandPrimary.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(radius > 64 ? 32 : radius),
          ),
        ),
        SizedBox(height: DSSpacing.s2),
        Text(label, style: DSTextStyle.labelSmall.copyWith(color: DSColors.textSecondary), textAlign: TextAlign.center),
      ],
    );
  }
}

class _RadiusCard extends StatelessWidget {
  const _RadiusCard({required this.label, required this.radius, required this.height, required this.color, this.border = false, this.topOnly = false});
  final String label;
  final double radius;
  final double height;
  final Color  color;
  final bool   border;
  final bool   topOnly;

  @override
  Widget build(BuildContext context) {
    final br = topOnly
        ? BorderRadius.vertical(top: Radius.circular(radius))
        : BorderRadius.circular(radius > 100 ? height / 2 : radius);

    return Container(
      height:     height,
      decoration: BoxDecoration(
        color:        color,
        borderRadius: br,
        border: border ? Border.all(color: DSColors.borderDefault) : null,
        boxShadow: border ? null : DSShadow.sm,
      ),
      child: Center(
        child: Text(
          label,
          style:     DSTextStyle.labelSmall.copyWith(
            color: border ? DSColors.textSecondary : DSColors.textOnPrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
