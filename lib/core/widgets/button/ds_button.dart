import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../tokens/design_tokens.dart';

/// Button variant — maps to components.json button.variant
enum DSButtonVariant { filled, outlined, ghost, destructive }

/// Button size — maps to components.json button.size
enum DSButtonSize { sm, md, lg }

/// BIZ Design System — DSButton
///
/// ─────────────────────────────────────────
/// DESIGNER: All visual config is in assets/design_tokens/components.json
///           under "button". Change colors, radius, padding there.
///
/// DEV: Wire the [onPressed] callback with your action.
///      Use [leadingIcon] / [trailingIcon] for icon buttons.
///      For async actions use [onPressed] returning a Future — the button
///      shows a loading state automatically.
/// ─────────────────────────────────────────
///
/// Example:
///   DSButton(
///     label: 'Save',
///     onPressed: () => _save(),           // <── DEV: your action here
///   )
///
///   DSButton.icon(
///     icon: Icons.delete,
///     variant: DSButtonVariant.destructive,
///     onPressed: () => _delete(),
///   )
class DSButton extends StatefulWidget {
  const DSButton({
    super.key,
    required this.label,
    this.onPressed,                         // DEV: required for interactivity
    this.onLongPress,                       // DEV: optional long-press action
    this.variant   = DSButtonVariant.filled,
    this.size      = DSButtonSize.md,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  /// Icon-only constructor
  const DSButton.icon({
    super.key,
    required IconData this.leadingIcon,
    this.onPressed,
    this.onLongPress,
    this.variant  = DSButtonVariant.filled,
    this.size     = DSButtonSize.md,
    this.isLoading = false,
  })  : label        = null,
        trailingIcon = null,
        isFullWidth  = false;

  final String?          label;
  final VoidCallback?    onPressed;         // DEV ACTION SLOT
  final VoidCallback?    onLongPress;       // DEV ACTION SLOT
  final DSButtonVariant  variant;
  final DSButtonSize     size;
  final IconData?        leadingIcon;
  final IconData?        trailingIcon;
  final bool             isLoading;
  final bool             isFullWidth;

  @override
  State<DSButton> createState() => _DSButtonState();
}

class _DSButtonState extends State<DSButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final tokens = _ButtonTokens.fromVariantAndSize(widget.variant, widget.size);
    final isDisabled = widget.onPressed == null && !widget.isLoading;

    final bgColor = isDisabled
        ? (widget.variant == DSButtonVariant.filled ||
                   widget.variant == DSButtonVariant.destructive
               ? DSColors.neutral200
               : Colors.transparent)
        : (_isPressed ? tokens.backgroundPressed : tokens.background);

    final fgColor = isDisabled ? DSColors.textDisabled : tokens.foreground;

    Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading)
          SizedBox(
            width:  tokens.iconSize,
            height: tokens.iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(fgColor),
            ),
          )
        else ...[
          if (widget.leadingIcon != null) ...[
            Icon(widget.leadingIcon, size: tokens.iconSize, color: fgColor),
            if (widget.label != null) SizedBox(width: DSSpacing.s2),
          ],
          if (widget.label != null)
            Text(widget.label!, style: tokens.textStyle.copyWith(color: fgColor)),
          if (widget.trailingIcon != null) ...[
            if (widget.label != null) SizedBox(width: DSSpacing.s2),
            Icon(widget.trailingIcon, size: tokens.iconSize, color: fgColor),
          ],
        ],
      ],
    );

    Widget button = AnimatedContainer(
      duration:   DSDuration.fast,
      height:     tokens.height,
      decoration: BoxDecoration(
        color:        bgColor,
        borderRadius: BorderRadius.circular(tokens.radius),
        border:       tokens.borderColor != null
            ? Border.all(
                color: isDisabled ? DSColors.borderDisabled : tokens.borderColor!,
                width: tokens.borderWidth,
              )
            : null,
      ),
      child: Material(
        color:        Colors.transparent,
        borderRadius: BorderRadius.circular(tokens.radius),
        child: InkWell(
          onTap:        widget.isLoading || isDisabled ? null : widget.onPressed,
          onLongPress:  widget.isLoading || isDisabled ? null : widget.onLongPress,
          onTapDown:    (_) => setState(() => _isPressed = true),
          onTapUp:      (_) => setState(() => _isPressed = false),
          onTapCancel:  ()  => setState(() => _isPressed = false),
          borderRadius: BorderRadius.circular(tokens.radius),
          splashColor:  tokens.foreground.withValues(alpha: 0.12),
          highlightColor: tokens.foreground.withValues(alpha: 0.06),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: widget.label == null ? tokens.paddingV : tokens.paddingH,
              vertical:   tokens.paddingV,
            ),
            child: content,
          ),
        ),
      ),
    );

    if (widget.isFullWidth) {
      button = SizedBox(width: double.infinity, child: button);
    }

    return button;
  }
}

// ─── Internal token resolver ───────────────────────────────────────────────

class _ButtonTokens {
  final double   height;
  final double   paddingH;
  final double   paddingV;
  final double   iconSize;
  final double   radius;
  final TextStyle textStyle;
  final Color    background;
  final Color    backgroundPressed;
  final Color    foreground;
  final Color?   borderColor;
  final double   borderWidth;

  const _ButtonTokens({
    required this.height,
    required this.paddingH,
    required this.paddingV,
    required this.iconSize,
    required this.radius,
    required this.textStyle,
    required this.background,
    required this.backgroundPressed,
    required this.foreground,
    this.borderColor,
    this.borderWidth = 0,
  });

  static _ButtonTokens fromVariantAndSize(
    DSButtonVariant variant,
    DSButtonSize size,
  ) {
    // Size tokens — height/padding scale with screen size
    final (h, ph, pv, ts, is_) = switch (size) {
      DSButtonSize.sm => (32.0.h, DSSpacing.s5,  DSSpacing.s3, DSTextStyle.labelMedium, DSIconSize.xs),
      DSButtonSize.md => (44.0.h, DSSpacing.s6,  10.0.h,       DSTextStyle.labelLarge,  DSIconSize.sm),
      DSButtonSize.lg => (52.0.h, DSSpacing.s7,  14.0.h,       DSTextStyle.labelLarge,  DSIconSize.md),
    };

    // Variant tokens
    return switch (variant) {
      DSButtonVariant.filled => _ButtonTokens(
          height:            h,
          paddingH:          ph,
          paddingV:          pv,
          iconSize:          is_,
          radius:            DSRadius.md,
          textStyle:         ts,
          background:        DSColors.brandPrimary,
          backgroundPressed: DSColors.brandPrimaryDark,
          foreground:        DSColors.textOnPrimary,
        ),
      DSButtonVariant.outlined => _ButtonTokens(
          height:            h,
          paddingH:          ph,
          paddingV:          pv,
          iconSize:          is_,
          radius:            DSRadius.md,
          textStyle:         ts,
          background:        Colors.transparent,
          backgroundPressed: DSColors.brandPrimaryLight,
          foreground:        DSColors.brandPrimary,
          borderColor:       DSColors.brandPrimary,
          borderWidth:       1.5.w,
        ),
      DSButtonVariant.ghost => _ButtonTokens(
          height:            h,
          paddingH:          ph,
          paddingV:          pv,
          iconSize:          is_,
          radius:            DSRadius.md,
          textStyle:         ts,
          background:        Colors.transparent,
          backgroundPressed: DSColors.brandPrimaryLight,
          foreground:        DSColors.brandPrimary,
        ),
      DSButtonVariant.destructive => _ButtonTokens(
          height:            h,
          paddingH:          ph,
          paddingV:          pv,
          iconSize:          is_,
          radius:            DSRadius.md,
          textStyle:         ts,
          background:        DSColors.semanticError,
          backgroundPressed: const Color(0xFFD93025),
          foreground:        DSColors.textOnPrimary,
        ),
    };
  }
}
