import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../tokens/design_tokens.dart';

enum DSBadgeVariant { neutral, primary, success, error, warning }

/// BIZ Design System — DSBadge
///
/// Status badge / chip. Designer controls colors via components.json → "badge".
///
/// Usage:
///   DSBadge(label: 'Active', variant: DSBadgeVariant.success)
///   DSBadge.dot(variant: DSBadgeVariant.error)
///   DSBadge.count(count: 5)                 // notification counter
class DSBadge extends StatelessWidget {
  const DSBadge({
    super.key,
    required this.label,
    this.variant  = DSBadgeVariant.neutral,
    this.leadingIcon,
    this.onTap,                              // DEV ACTION SLOT (optional)
  });

  /// Dot-only badge (status indicator)
  const DSBadge.dot({
    super.key,
    this.variant = DSBadgeVariant.neutral,
  })  : label       = null,
        leadingIcon = null,
        onTap       = null;

  /// Numeric counter badge (notification count)
  factory DSBadge.count({
    Key? key,
    required int count,
    DSBadgeVariant variant = DSBadgeVariant.error,
    int maxCount = 99,
  }) {
    final label = count > maxCount ? '$maxCount+' : '$count';
    return DSBadge(key: key, label: label, variant: variant);
  }

  final String?         label;
  final DSBadgeVariant  variant;
  final IconData?       leadingIcon;
  final VoidCallback?   onTap;       // DEV ACTION SLOT

  @override
  Widget build(BuildContext context) {
    final tokens = _badgeTokens(variant);

    // Dot-only
    if (label == null) {
      return Container(
        width:  8,
        height: 8,
        decoration: BoxDecoration(
          color:  tokens.background,
          shape:  BoxShape.circle,
        ),
      );
    }

    Widget badge = Container(
      decoration: BoxDecoration(
        color:        tokens.background,
        borderRadius: DSRadius.fullAll,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: DSSpacing.s4,
        vertical:   DSSpacing.s2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 10.r, color: tokens.foreground),
            SizedBox(width: DSSpacing.s1),
          ],
          Text(
            label!,
            style: DSTextStyle.labelSmall.copyWith(color: tokens.foreground),
          ),
        ],
      ),
    );

    if (onTap != null) {
      badge = GestureDetector(onTap: onTap, child: badge);
    }

    return badge;
  }

  _BadgeTokens _badgeTokens(DSBadgeVariant v) => switch (v) {
    DSBadgeVariant.neutral => const _BadgeTokens(
        background: DSColors.neutral100,
        foreground: DSColors.textPrimary,
      ),
    DSBadgeVariant.primary => const _BadgeTokens(
        background: DSColors.brandPrimaryLight,
        foreground: DSColors.brandPrimary,
      ),
    DSBadgeVariant.success => const _BadgeTokens(
        background: DSColors.semanticSuccessLight,
        foreground: DSColors.semanticSuccess,
      ),
    DSBadgeVariant.error => const _BadgeTokens(
        background: DSColors.semanticErrorLight,
        foreground: DSColors.semanticError,
      ),
    DSBadgeVariant.warning => const _BadgeTokens(
        background: DSColors.semanticWarningLight,
        foreground: Color(0xFF5B4200),
      ),
  };
}

class _BadgeTokens {
  final Color background;
  final Color foreground;
  const _BadgeTokens({required this.background, required this.foreground});
}
