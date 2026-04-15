import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogDialogsScreen extends StatelessWidget {
  const CatalogDialogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Dialogs',
      searchHint: 'Search dialog type...',
      entries: [
        CatalogEntry(
          name:        'Confirm Dialog',
          description: 'DSDialog.confirm() — returns bool? true/false/null',
          tags:        ['confirm', 'modal', 'alert', 'yes no'],
          builder: (ctx) => DSButton(
            label:       'Show Confirm Dialog',
            variant:     DSButtonVariant.outlined,
            leadingIcon: Icons.help_outline,
            onPressed: () async {
              final ok = await DSDialog.confirm(
                context:      ctx,
                title:        'Confirm action?',
                body:         'This will perform the action. Are you sure you want to continue?',
                confirmLabel: 'Yes, continue',
                cancelLabel:  'Cancel',
              );
              if (ctx.mounted) {
                ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                  content:  Text(ok == true ? 'Confirmed!' : 'Cancelled'),
                  behavior: SnackBarBehavior.floating,
                ));
              }
            },
          ),
        ),
        CatalogEntry(
          name:        'Destructive Dialog',
          description: 'isDestructive: true — red confirm button, warning icon',
          tags:        ['destructive', 'delete', 'danger', 'irreversible', 'red'],
          builder: (ctx) => DSButton(
            label:       'Show Destructive Dialog',
            variant:     DSButtonVariant.destructive,
            leadingIcon: Icons.delete_outline,
            onPressed: () async {
              final ok = await DSDialog.confirm(
                context:       ctx,
                title:         'Delete account?',
                body:          'All your data will be permanently deleted. This action cannot be undone.',
                confirmLabel:  'Delete account',
                cancelLabel:   'Keep account',
                isDestructive: true,
                icon:          Icons.warning_amber_rounded,
              );
              if (ctx.mounted) {
                ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                  content:  Text(ok == true ? 'Account deleted' : 'Cancelled'),
                  behavior: SnackBarBehavior.floating,
                ));
              }
            },
          ),
        ),
        CatalogEntry(
          name:        'Alert Dialog',
          description: 'DSDialog.alert() — no cancel button, just OK',
          tags:        ['alert', 'info', 'ok', 'single action'],
          builder: (ctx) => Wrap(
            spacing: DSSpacing.s4, runSpacing: DSSpacing.s4,
            children: [
              DSButton(
                label:       'Success Alert',
                variant:     DSButtonVariant.ghost,
                leadingIcon: Icons.check_circle_outline,
                onPressed: () => DSDialog.alert(
                  context:      ctx,
                  title:        'Payment successful!',
                  body:         'Your order #1234 has been placed and is being processed.',
                  icon:         Icons.check_circle_outline,
                  confirmLabel: 'Great!',
                ),
              ),
              DSButton(
                label:       'Error Alert',
                variant:     DSButtonVariant.ghost,
                leadingIcon: Icons.error_outline,
                onPressed: () => DSDialog.alert(
                  context:      ctx,
                  title:        'Payment failed',
                  body:         'We couldn\'t process your payment. Please check your card details and try again.',
                  icon:         Icons.error_outline,
                  confirmLabel: 'Try again',
                ),
              ),
            ],
          ),
        ),
        CatalogEntry(
          name:        'Dialog with Custom Content',
          description: 'content slot — any widget inside the dialog body',
          tags:        ['custom', 'content', 'widget', 'slot'],
          builder: (ctx) => DSButton(
            label:    'Show Custom Dialog',
            onPressed: () => DSDialog.confirm(
              context:      ctx,
              title:        'Rate your experience',
              confirmLabel: 'Submit',
              cancelLabel:  'Skip',
              icon:         Icons.star_border,
              content:      const _RatingContent(),
            ),
          ),
        ),
      ],
    );
  }
}

class _RatingContent extends StatefulWidget {
  const _RatingContent();

  @override
  State<_RatingContent> createState() => _RatingContentState();
}

class _RatingContentState extends State<_RatingContent> {
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) => GestureDetector(
        onTap: () => setState(() => _rating = i + 1),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: DSSpacing.s2),
          child: Icon(
            i < _rating ? Icons.star : Icons.star_border,
            color: DSColors.brandTertiary,
            size: DSIconSize.lg,
          ),
        ),
      )),
    );
  }
}
