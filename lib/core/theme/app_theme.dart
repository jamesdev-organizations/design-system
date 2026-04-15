import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../tokens/design_tokens.dart';

/// BIZ Design System — AppTheme
///
/// Converts DSColors, DSTextStyle, DSRadius tokens into Flutter ThemeData.
/// Designer controls the look via tokens.json — devs consume this theme.
///
/// Usage:
///   MaterialApp(
///     theme: AppTheme.light,
///     darkTheme: AppTheme.dark,
///   )
abstract final class AppTheme {
  static ThemeData get light => _build(brightness: Brightness.light);
  static ThemeData get dark  => _build(brightness: Brightness.dark);

  static ThemeData _build({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme(
      brightness:      brightness,
      primary:         DSColors.brandPrimary,
      onPrimary:       DSColors.textOnPrimary,
      primaryContainer: DSColors.brandPrimaryLight,
      onPrimaryContainer: DSColors.brandPrimary,
      secondary:       DSColors.brandSecondary,
      onSecondary:     DSColors.textOnPrimary,
      secondaryContainer: DSColors.brandSecondaryLight,
      onSecondaryContainer: DSColors.brandSecondary,
      tertiary:        DSColors.brandTertiary,
      onTertiary:      DSColors.neutral800,
      tertiaryContainer: DSColors.brandTertiaryLight,
      onTertiaryContainer: DSColors.neutral800,
      error:           DSColors.semanticError,
      onError:         DSColors.textOnError,
      errorContainer:  DSColors.semanticErrorLight,
      onErrorContainer: DSColors.semanticError,
      surface:         isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
      onSurface:       isDark ? DSColors.neutral0   : DSColors.textPrimary,
      surfaceContainerHighest: isDark ? DSColors.neutral700 : DSColors.surfaceSurface1,
      outline:         DSColors.borderDefault,
      outlineVariant:  DSColors.borderDisabled,
      shadow:          DSColors.neutral900,
      scrim:           DSColors.surfaceOverlay,
      inverseSurface:  isDark ? DSColors.neutral0   : DSColors.neutral800,
      onInverseSurface: isDark ? DSColors.neutral800 : DSColors.neutral0,
      inversePrimary:  DSColors.brandPrimaryLight,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: DSFontFamily.sans,

      // ── Typography ───────────────────────────────────────────────────────
      textTheme: TextTheme(
        displayLarge:   DSTextStyle.displayLarge,
        displayMedium:  DSTextStyle.displayMedium,
        displaySmall:   DSTextStyle.displaySmall,
        headlineLarge:  DSTextStyle.headlineLarge,
        headlineMedium: DSTextStyle.headlineMedium,
        headlineSmall:  DSTextStyle.headlineSmall,
        titleLarge:     DSTextStyle.titleLarge,
        titleMedium:    DSTextStyle.titleMedium,
        titleSmall:     DSTextStyle.titleSmall,
        bodyLarge:      DSTextStyle.bodyLarge,
        bodyMedium:     DSTextStyle.bodyMedium,
        bodySmall:      DSTextStyle.bodySmall,
        labelLarge:     DSTextStyle.labelLarge,
        labelMedium:    DSTextStyle.labelMedium,
        labelSmall:     DSTextStyle.labelSmall,
      ).apply(
        bodyColor: isDark ? DSColors.neutral0 : DSColors.textPrimary,
        displayColor: isDark ? DSColors.neutral0 : DSColors.textPrimary,
      ),

      // ── AppBar ───────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor:  isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        foregroundColor:  isDark ? DSColors.neutral0   : DSColors.textPrimary,
        elevation:        0,
        scrolledUnderElevation: 1,
        titleTextStyle:   DSTextStyle.titleLarge.copyWith(
          color: isDark ? DSColors.neutral0 : DSColors.textPrimary,
        ),
        centerTitle:      false,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(
          color: isDark ? DSColors.neutral0 : DSColors.textPrimary,
          size:  DSIconSize.md,
        ),
      ),

      // ── ElevatedButton ────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:          DSColors.brandPrimary,
          foregroundColor:          DSColors.textOnPrimary,
          disabledBackgroundColor:  DSColors.neutral200,
          disabledForegroundColor:  DSColors.textDisabled,
          textStyle:                DSTextStyle.labelLarge,
          minimumSize:              const Size(0, 44),
          padding:                  EdgeInsets.symmetric(
            horizontal: DSSpacing.s6,
            vertical:   DSSpacing.s4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: DSRadius.mdAll,
          ),
          elevation:    0,
          shadowColor:  Colors.transparent,
          animationDuration: DSDuration.normal,
        ),
      ),

      // ── OutlinedButton ────────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor:          DSColors.brandPrimary,
          disabledForegroundColor:  DSColors.textDisabled,
          textStyle:                DSTextStyle.labelLarge,
          minimumSize:              const Size(0, 44),
          padding:                  EdgeInsets.symmetric(
            horizontal: DSSpacing.s6,
            vertical:   DSSpacing.s4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: DSRadius.mdAll,
          ),
          side: const BorderSide(color: DSColors.brandPrimary, width: 1.5),
        ),
      ),

      // ── TextButton ────────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor:         DSColors.brandPrimary,
          disabledForegroundColor: DSColors.textDisabled,
          textStyle:               DSTextStyle.labelLarge,
          padding:                 EdgeInsets.symmetric(
            horizontal: DSSpacing.s4,
            vertical:   DSSpacing.s2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: DSRadius.smAll,
          ),
        ),
      ),

      // ── InputDecoration ───────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled:           true,
        fillColor:        isDark ? DSColors.neutral700 : DSColors.surfaceBackground,
        contentPadding:   EdgeInsets.symmetric(
          horizontal: DSSpacing.s6,
          vertical:   DSSpacing.s5,
        ),
        labelStyle:       DSTextStyle.bodyMedium.copyWith(
          color: DSColors.textSecondary,
        ),
        floatingLabelStyle: DSTextStyle.bodySmall.copyWith(
          color: DSColors.brandPrimary,
        ),
        hintStyle: DSTextStyle.bodyLarge.copyWith(
          color: DSColors.textDisabled,
        ),
        helperStyle: DSTextStyle.bodySmall.copyWith(
          color: DSColors.textSecondary,
        ),
        errorStyle: DSTextStyle.bodySmall.copyWith(
          color: DSColors.semanticError,
        ),
        border: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderFocused, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderError),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderError, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: DSRadius.smAll,
          borderSide: const BorderSide(color: DSColors.borderDisabled),
        ),
      ),

      // ── Card ──────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color:       isDark ? DSColors.neutral700 : DSColors.surfaceSurface1,
        elevation:   0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.lgAll,
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Chip ──────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor:       DSColors.neutral100,
        selectedColor:         DSColors.brandPrimaryLight,
        labelStyle:            DSTextStyle.labelMedium,
        padding:               EdgeInsets.symmetric(
          horizontal: DSSpacing.s4,
          vertical:   DSSpacing.s2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.fullAll,
        ),
        side:          const BorderSide(color: DSColors.borderDefault),
        iconTheme:     IconThemeData(size: DSIconSize.sm),
      ),

      // ── BottomNavigationBar ───────────────────────────────────────────────
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:         isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        selectedItemColor:       DSColors.brandPrimary,
        unselectedItemColor:     DSColors.neutral500,
        selectedLabelStyle:      DSTextStyle.labelSmall,
        unselectedLabelStyle:    DSTextStyle.labelSmall,
        type:                    BottomNavigationBarType.fixed,
        elevation:               8,
      ),

      // ── NavigationBar (Material 3) ────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:     isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        indicatorColor:      DSColors.brandPrimaryLight,
        labelTextStyle:      WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DSTextStyle.labelSmall.copyWith(color: DSColors.brandPrimary);
          }
          return DSTextStyle.labelSmall.copyWith(color: DSColors.neutral500);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: DSColors.brandPrimary, size: DSIconSize.md);
          }
          return IconThemeData(color: DSColors.neutral500, size: DSIconSize.md);
        }),
        elevation: 8,
        height:    64,
      ),

      // ── BottomSheet ───────────────────────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor:   isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        modalBackgroundColor: isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(DSRadius.xl)),
        ),
        showDragHandle:    true,
        dragHandleColor:   DSColors.neutral300,
        dragHandleSize:    Size(40, 4),
        modalElevation:    8,
      ),

      // ── Dialog ────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
        elevation:       0,
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.xlAll,
        ),
        titleTextStyle:   DSTextStyle.titleLarge.copyWith(
          color: isDark ? DSColors.neutral0 : DSColors.textPrimary,
        ),
        contentTextStyle: DSTextStyle.bodyMedium.copyWith(
          color: isDark ? DSColors.neutral200 : DSColors.textSecondary,
        ),
        actionsPadding: EdgeInsets.all(DSSpacing.s6),
      ),

      // ── SnackBar ──────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor:  DSColors.neutral800,
        contentTextStyle: DSTextStyle.bodyMedium.copyWith(color: DSColors.neutral0),
        actionTextColor:  DSColors.brandPrimaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.mdAll,
        ),
        behavior:  SnackBarBehavior.floating,
        elevation: 4,
      ),

      // ── Switch ────────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DSColors.textOnPrimary;
          return DSColors.neutral400;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DSColors.brandPrimary;
          return DSColors.neutral200;
        }),
      ),

      // ── Checkbox ─────────────────────────────────────────────────────────
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DSColors.brandPrimary;
          return Colors.transparent;
        }),
        checkColor:  WidgetStatePropertyAll(DSColors.textOnPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.xsAll,
        ),
        side: const BorderSide(color: DSColors.borderDefault, width: 1.5),
      ),

      // ── Radio ─────────────────────────────────────────────────────────────
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DSColors.brandPrimary;
          return DSColors.borderDefault;
        }),
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color:     DSColors.borderDefault,
        thickness: 1,
        space:     1,
      ),

      // ── Icon ─────────────────────────────────────────────────────────────
      iconTheme: IconThemeData(
        color: DSColors.textPrimary,
        size:  DSIconSize.md,
      ),

      // ── ListTile ─────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: DSSpacing.s6,
          vertical:   DSSpacing.s2,
        ),
        titleTextStyle:    DSTextStyle.bodyLarge,
        subtitleTextStyle: DSTextStyle.bodySmall.copyWith(
          color: DSColors.textSecondary,
        ),
        minVerticalPadding:    DSSpacing.s4,
        iconColor:             DSColors.neutral600,
        selectedTileColor:     DSColors.brandPrimaryLight,
        selectedColor:         DSColors.brandPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: DSRadius.smAll,
        ),
      ),

      // ── TabBar ───────────────────────────────────────────────────────────
      tabBarTheme: TabBarThemeData(
        labelColor:          DSColors.brandPrimary,
        unselectedLabelColor: DSColors.neutral500,
        labelStyle:          DSTextStyle.labelLarge,
        unselectedLabelStyle: DSTextStyle.labelLarge,
        indicatorColor:      DSColors.brandPrimary,
        indicatorSize:       TabBarIndicatorSize.label,
        dividerColor:        DSColors.borderDefault,
      ),

      // ── Tooltip ──────────────────────────────────────────────────────────
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color:        DSColors.neutral800,
          borderRadius: DSRadius.xsAll,
        ),
        textStyle: DSTextStyle.bodySmall.copyWith(color: DSColors.neutral0),
        padding:   EdgeInsets.symmetric(
          horizontal: DSSpacing.s4,
          vertical:   DSSpacing.s2,
        ),
      ),

      // ── Scaffold ─────────────────────────────────────────────────────────
      scaffoldBackgroundColor: isDark ? DSColors.neutral800 : DSColors.surfaceBackground,
    );
  }
}
