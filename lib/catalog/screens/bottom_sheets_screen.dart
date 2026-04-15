import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogBottomSheetsScreen extends StatelessWidget {
  const CatalogBottomSheetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Bottom Sheets',
      searchHint: 'Search sheet type...',
      entries: [
        CatalogEntry(
          name:        'Basic Sheet',
          description: 'DSBottomSheet.show() — with title and close button',
          tags:        ['basic', 'modal', 'sheet'],
          builder: (ctx) => DSButton(
            label:       'Show Basic Sheet',
            variant:     DSButtonVariant.outlined,
            leadingIcon: Icons.expand_less,
            onPressed: () => DSBottomSheet.show(
              context: ctx,
              title:   'Sheet Title',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('This is the sheet content area.', style: DSTextStyle.bodyMedium),
                  SizedBox(height: DSSpacing.s4),
                  Text('Drag down or tap X to close.', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
                  SizedBox(height: DSSpacing.s7),
                  DSButton(label: 'Primary Action', isFullWidth: true, onPressed: () => Navigator.pop(ctx)),
                  SizedBox(height: DSSpacing.s4),
                  DSButton(label: 'Cancel', variant: DSButtonVariant.ghost, isFullWidth: true, onPressed: () => Navigator.pop(ctx)),
                ],
              ),
            ),
          ),
        ),
        CatalogEntry(
          name:        'Sheet with Subtitle',
          description: 'title + subtitle in the header',
          tags:        ['subtitle', 'header', 'description'],
          builder: (ctx) => DSButton(
            label:    'Show Sheet with Subtitle',
            onPressed: () => DSBottomSheet.show(
              context:  ctx,
              title:    'Select Address',
              subtitle: '3 saved addresses',
              child: Column(
                children: List.generate(3, (i) => ListTile(
                  leading:   Icon(Icons.location_on_outlined, color: DSColors.brandPrimary),
                  title:     Text('Home Address ${i + 1}', style: DSTextStyle.bodyMedium),
                  subtitle:  Text('123 Street, City', style: DSTextStyle.bodySmall),
                  trailing:  i == 0 ? const DSBadge(label: 'Default', variant: DSBadgeVariant.primary) : null,
                  onTap:     () => Navigator.pop(ctx),
                )),
              ),
            ),
          ),
        ),
        CatalogEntry(
          name:        'Sheet with Action Button',
          description: 'actions slot — widget(s) in the header right area',
          tags:        ['action', 'header button', 'edit'],
          builder: (ctx) => DSButton(
            label:    'Show Sheet with Header Action',
            onPressed: () => DSBottomSheet.show(
              context: ctx,
              title:   'Notifications',
              actions: [
                TextButton(
                  onPressed: () {},
                  child: Text('Mark all read', style: DSTextStyle.labelLarge.copyWith(color: DSColors.brandPrimary)),
                ),
              ],
              child: Column(
                children: List.generate(4, (i) => ListTile(
                  leading:  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: DSColors.brandPrimaryLight, shape: BoxShape.circle),
                    child: Icon(Icons.notifications_outlined, color: DSColors.brandPrimary, size: DSIconSize.sm),
                  ),
                  title:    Text('Notification ${i + 1}', style: DSTextStyle.bodyMedium),
                  subtitle: Text('2 hours ago', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
                  trailing: i < 2 ? DSBadge.dot(variant: DSBadgeVariant.primary) : null,
                )),
              ),
            ),
          ),
        ),
        CatalogEntry(
          name:        'Non-dismissible Sheet',
          description: 'isDismissible: false — forces user to take action',
          tags:        ['force', 'non dismissible', 'required action'],
          builder: (ctx) => DSButton(
            label:    'Show Force Action Sheet',
            onPressed: () => DSBottomSheet.show(
              context:       ctx,
              isDismissible: false,
              title:         'Rate your experience',
              subtitle:      'Help us improve the app',
              child: Column(
                children: [
                  SizedBox(height: DSSpacing.s4),
                  const _StarRatingWidget(),
                  SizedBox(height: DSSpacing.s7),
                  DSButton(
                    label:       'Submit Rating',
                    isFullWidth: true,
                    onPressed:   () => Navigator.pop(ctx),
                  ),
                  SizedBox(height: DSSpacing.s4),
                  DSButton(
                    label:    'Skip for now',
                    variant:  DSButtonVariant.ghost,
                    isFullWidth: true,
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
            ),
          ),
        ),
        CatalogEntry(
          name:        'Sort & Filter Sheet',
          description: 'Common pattern — list of options with selection',
          tags:        ['sort', 'filter', 'options', 'select', 'list'],
          builder: (ctx) => DSButton(
            label:       'Show Sort Options',
            variant:     DSButtonVariant.outlined,
            leadingIcon: Icons.sort,
            onPressed: () => DSBottomSheet.show(
              context: ctx,
              title:   'Sort by',
              child: Column(
                children: [
                  'Newest first',
                  'Oldest first',
                  'Price: Low to High',
                  'Price: High to Low',
                  'Most popular',
                ].map((opt) => ListTile(
                  title:   Text(opt, style: DSTextStyle.bodyLarge),
                  leading: Icon(Icons.radio_button_unchecked, color: DSColors.neutral400, size: DSIconSize.md),
                  onTap:   () => Navigator.pop(ctx),
                )).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StarRatingWidget extends StatefulWidget {
  const _StarRatingWidget();
  @override State<_StarRatingWidget> createState() => _StarRatingWidgetState();
}
class _StarRatingWidgetState extends State<_StarRatingWidget> {
  int _rating = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) => GestureDetector(
        onTap: () => setState(() => _rating = i + 1),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: DSSpacing.s3),
          child: Icon(
            i < _rating ? Icons.star : Icons.star_border,
            color: DSColors.brandTertiary,
            size: 36,
          ),
        ),
      )),
    );
  }
}
