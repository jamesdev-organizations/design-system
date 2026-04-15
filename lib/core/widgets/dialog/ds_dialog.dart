import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../tokens/design_tokens.dart';
import '../button/ds_button.dart';

/// BIZ Design System — DSDialog
///
/// ─────────────────────────────────────────
/// DESIGNER: Visual config in components.json → "dialog"
///
/// DEV: Use DSDialog.confirm() / DSDialog.alert() static helpers.
///      Wire [onConfirm] and [onCancel] with your logic.
/// ─────────────────────────────────────────
///
/// Usage:
///   final confirmed = await DSDialog.confirm(
///     context: context,
///     title: 'Delete account?',
///     body: 'This action cannot be undone.',
///     onConfirm: () => _deleteAccount(),   // <── DEV: your action
///   );
class DSDialog extends StatelessWidget {
  const DSDialog({
    super.key,
    required this.title,
    this.body,
    this.content,
    this.confirmLabel   = 'Confirm',
    this.cancelLabel    = 'Cancel',
    this.onConfirm,                          // DEV ACTION SLOT
    this.onCancel,                           // DEV ACTION SLOT
    this.isDestructive  = false,
    this.showCancel     = true,
    this.icon,
  });

  final String         title;
  final String?        body;
  final Widget?        content;             // custom content slot
  final String         confirmLabel;
  final String         cancelLabel;
  final VoidCallback?  onConfirm;           // DEV ACTION SLOT
  final VoidCallback?  onCancel;            // DEV ACTION SLOT
  final bool           isDestructive;
  final bool           showCancel;
  final IconData?      icon;

  /// Confirmation dialog — returns true if confirmed, false/null otherwise
  static Future<bool?> confirm({
    required BuildContext context,
    required String       title,
    String?               body,
    Widget?               content,
    String                confirmLabel  = 'Confirm',
    String                cancelLabel   = 'Cancel',
    VoidCallback?         onConfirm,    // DEV ACTION SLOT
    VoidCallback?         onCancel,     // DEV ACTION SLOT
    bool                  isDestructive = false,
    IconData?             icon,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (_) => DSDialog(
        title:        title,
        body:         body,
        content:      content,
        confirmLabel: confirmLabel,
        cancelLabel:  cancelLabel,
        onConfirm:    onConfirm,
        onCancel:     onCancel,
        isDestructive: isDestructive,
        icon:         icon,
      ),
    );
  }

  /// Simple alert dialog (no cancel button)
  static Future<void> alert({
    required BuildContext context,
    required String       title,
    String?               body,
    String                confirmLabel = 'OK',
    IconData?             icon,
  }) {
    return showDialog(
      context: context,
      builder: (_) => DSDialog(
        title:        title,
        body:         body,
        confirmLabel: confirmLabel,
        showCancel:   false,
        icon:         icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 400.w),
        child: Padding(
          padding: EdgeInsets.all(DSSpacing.s7),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Icon (optional) ───────────────────────────────────────
              if (icon != null) ...[
                Center(
                  child: Container(
                    width:  56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isDestructive
                          ? DSColors.semanticErrorLight
                          : DSColors.brandPrimaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size:  DSIconSize.lg,
                      color: isDestructive
                          ? DSColors.semanticError
                          : DSColors.brandPrimary,
                    ),
                  ),
                ),
                SizedBox(height: DSSpacing.s6),
              ],

              // ── Title ─────────────────────────────────────────────────
              Text(title, style: DSTextStyle.titleLarge),

              // ── Body ──────────────────────────────────────────────────
              if (body != null) ...[
                SizedBox(height: DSSpacing.s4),
                Text(
                  body!,
                  style: DSTextStyle.bodyMedium.copyWith(
                    color: DSColors.textSecondary,
                  ),
                ),
              ],

              // ── Custom content ────────────────────────────────────────
              if (content != null) ...[
                SizedBox(height: DSSpacing.s5),
                content!,
              ],

              SizedBox(height: DSSpacing.s7),

              // ── Actions ───────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (showCancel) ...[
                    DSButton(
                      label:   cancelLabel,
                      variant: DSButtonVariant.ghost,
                      onPressed: () {
                        Navigator.of(context).pop(false);
                        onCancel?.call();              // DEV action
                      },
                    ),
                    SizedBox(width: DSSpacing.s4),
                  ],
                  DSButton(
                    label:   confirmLabel,
                    variant: isDestructive
                        ? DSButtonVariant.destructive
                        : DSButtonVariant.filled,
                    onPressed: () {
                      Navigator.of(context).pop(true);
                      onConfirm?.call();               // DEV action
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
