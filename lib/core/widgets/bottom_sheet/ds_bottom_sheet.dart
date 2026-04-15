import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../tokens/design_tokens.dart';

/// BIZ Design System — DSBottomSheet
///
/// ─────────────────────────────────────────
/// DESIGNER: Visual config in components.json → "bottomSheet"
///
/// DEV: Call DSBottomSheet.show() to present the sheet.
///      Wire [onDismiss] if you need to react to close events.
/// ─────────────────────────────────────────
///
/// Usage:
///   DSBottomSheet.show(
///     context: context,
///     title: 'Options',
///     onDismiss: () => _onClose(),         // <── DEV: your action
///     child: MyOptionsContent(),
///   );
class DSBottomSheet extends StatelessWidget {
  const DSBottomSheet({
    super.key,
    this.title,
    this.subtitle,
    required this.child,
    this.onDismiss,                          // DEV ACTION SLOT
    this.isDismissible = true,
    this.showHandle    = true,
    this.actions,
    this.padding,
  });

  final String?        title;
  final String?        subtitle;
  final Widget         child;
  final VoidCallback?  onDismiss;           // DEV ACTION SLOT
  final bool           isDismissible;
  final bool           showHandle;
  final List<Widget>?  actions;
  final EdgeInsetsGeometry? padding;

  /// Static helper — DEV calls this from their screen
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String?      title,
    String?      subtitle,
    VoidCallback? onDismiss,               // DEV ACTION SLOT
    bool          isDismissible = true,
    bool          isScrollControlled = true,
    List<Widget>? actions,
  }) {
    return showModalBottomSheet<T>(
      context:             context,
      isDismissible:       isDismissible,
      isScrollControlled:  isScrollControlled,
      enableDrag:          isDismissible,
      backgroundColor:     Colors.transparent,
      builder: (_) => DSBottomSheet(
        title:         title,
        subtitle:      subtitle,
        onDismiss:     onDismiss,
        isDismissible: isDismissible,
        actions:       actions,
        child:         child,
      ),
    ).then((v) {
      onDismiss?.call();
      return v;
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        decoration: BoxDecoration(
          color: DSColors.surfaceBackground,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(DSRadius.xl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Handle ──────────────────────────────────────────────────
            if (showHandle)
              Padding(
                padding: EdgeInsets.only(top: DSSpacing.s5),
                child: Container(
                  width:  40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color:        DSColors.neutral300,
                    borderRadius: DSRadius.fullAll,
                  ),
                ),
              ),

            // ── Header ──────────────────────────────────────────────────
            if (title != null || actions != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  DSSpacing.s6,
                  DSSpacing.s5,
                  DSSpacing.s6,
                  0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (title != null)
                            Text(title!, style: DSTextStyle.titleMedium),
                          if (subtitle != null) ...[
                            SizedBox(height: DSSpacing.s1),
                            Text(
                              subtitle!,
                              style: DSTextStyle.bodySmall.copyWith(
                                color: DSColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (actions != null) ...actions!,
                    // DEV: close button — wire to Navigator.pop or onDismiss
                    if (isDismissible)
                      IconButton(
                        icon:    Icon(Icons.close, size: DSIconSize.md),
                        color:   DSColors.textSecondary,
                        onPressed: () {
                          Navigator.of(context).pop();
                          onDismiss?.call();          // DEV action
                        },
                      ),
                  ],
                ),
              ),

            // ── Divider ─────────────────────────────────────────────────
            if (title != null)
              Padding(
                padding: EdgeInsets.only(top: DSSpacing.s5),
                child: const Divider(height: 1),
              ),

            // ── Content ─────────────────────────────────────────────────
            Flexible(
              child: SingleChildScrollView(
                padding: padding ?? EdgeInsets.all(DSSpacing.s6),
                child: child,
              ),
            ),

            // ── Safe area bottom ────────────────────────────────────────
            SizedBox(height: MediaQuery.viewInsetsOf(context).bottom + DSSpacing.s6),
          ],
        ),
      ),
    );
  }
}
