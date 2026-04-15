import 'package:flutter/material.dart';
import '../../design_system.dart';

/// Shared search bar dùng cho cả home lẫn detail screens
class CatalogSearchBar extends StatelessWidget {
  const CatalogSearchBar({
    super.key,
    required this.controller,
    this.hint = 'Search...',
    this.onChanged,
  });

  final TextEditingController controller;
  final String                 hint;
  final ValueChanged<String>?  onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height:      44,
      decoration: BoxDecoration(
        color:        DSColors.surfaceSurface1,
        borderRadius: DSRadius.mdAll,
        border:       Border.all(color: DSColors.borderDefault),
      ),
      child: Row(
        children: [
          SizedBox(width: DSSpacing.s5),
          Icon(Icons.search, color: DSColors.neutral500, size: DSIconSize.sm),
          SizedBox(width: DSSpacing.s4),
          Expanded(
            child: TextField(
              controller:  controller,
              onChanged:   onChanged,
              style:       DSTextStyle.bodyMedium.copyWith(color: DSColors.textPrimary),
              decoration: InputDecoration(
                hintText:        hint,
                hintStyle:       DSTextStyle.bodyMedium.copyWith(color: DSColors.textDisabled),
                border:          InputBorder.none,
                enabledBorder:   InputBorder.none,
                focusedBorder:   InputBorder.none,
                filled:          false,
                contentPadding:  EdgeInsets.zero,
                isDense:         true,
              ),
              cursorColor: DSColors.brandPrimary,
            ),
          ),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (_, value, _) => value.text.isEmpty
                ? SizedBox(width: DSSpacing.s5)
                : GestureDetector(
                    onTap: () {
                      controller.clear();
                      onChanged?.call('');
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: DSSpacing.s3),
                      child: Icon(Icons.close, color: DSColors.neutral400, size: DSIconSize.xs),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
