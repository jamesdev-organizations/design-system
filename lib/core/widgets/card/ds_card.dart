import 'package:flutter/material.dart';
import '../../tokens/design_tokens.dart';

/// Card visual variant
enum DSCardVariant { elevated, outlined, filled }

/// BIZ Design System — DSCard
///
/// ─────────────────────────────────────────
/// DESIGNER: Visual config in components.json → "card"
///
/// DEV: Provide [onTap] to make the card tappable.
///      Wrap your content in the [child] slot.
/// ─────────────────────────────────────────
class DSCard extends StatelessWidget {
  const DSCard({
    super.key,
    required this.child,
    this.variant    = DSCardVariant.elevated,
    this.onTap,                              // DEV ACTION SLOT
    this.onLongPress,                        // DEV ACTION SLOT
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget         child;
  final DSCardVariant  variant;
  final VoidCallback?  onTap;               // DEV ACTION SLOT
  final VoidCallback?  onLongPress;         // DEV ACTION SLOT
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double?        width;
  final double?        height;
  final Clip           clipBehavior;

  @override
  Widget build(BuildContext context) {
    final tokens = _cardTokens(variant);

    Widget card = Container(
      width:  width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color:        tokens.background,
        borderRadius: BorderRadius.circular(tokens.radius),
        border:       tokens.borderColor != null
            ? Border.all(color: tokens.borderColor!, width: tokens.borderWidth)
            : null,
        boxShadow: tokens.shadows,
      ),
      clipBehavior: clipBehavior,
      child: Material(
        color:        Colors.transparent,
        borderRadius: BorderRadius.circular(tokens.radius),
        child: InkWell(
          onTap:       onTap,
          onLongPress: onLongPress,
          borderRadius: BorderRadius.circular(tokens.radius),
          splashColor: onTap != null ? DSColors.neutral300.withValues(alpha: 0.3) : Colors.transparent,
          child: Padding(
            padding: padding ?? EdgeInsets.all(tokens.padding),
            child:   child,
          ),
        ),
      ),
    );

    return card;
  }

  _CardTokens _cardTokens(DSCardVariant v) => switch (v) {
    DSCardVariant.elevated => _CardTokens(
        background:  DSColors.surfaceSurface1,
        shadows:     DSShadow.md,
        radius:      DSRadius.lg,
        padding:     DSSpacing.s6,
      ),
    DSCardVariant.outlined => _CardTokens(
        background:   DSColors.surfaceBackground,
        shadows:      DSShadow.none,
        radius:       DSRadius.lg,
        padding:      DSSpacing.s6,
        borderColor:  DSColors.borderDefault,
        borderWidth:  1.0,
      ),
    DSCardVariant.filled => _CardTokens(
        background:  DSColors.surfaceSurface1,
        shadows:     DSShadow.none,
        radius:      DSRadius.lg,
        padding:     DSSpacing.s6,
      ),
  };
}

class _CardTokens {
  final Color             background;
  final List<BoxShadow>   shadows;
  final double            radius;
  final double            padding;
  final Color?            borderColor;
  final double            borderWidth;

  const _CardTokens({
    required this.background,
    required this.shadows,
    required this.radius,
    required this.padding,
    this.borderColor,
    this.borderWidth = 0,
  });
}
