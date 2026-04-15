// GENERATED FILE — DO NOT EDIT MANUALLY
// Source: assets/design_tokens/tokens.json
// Run: dart run tools/generate_tokens.dart to regenerate
// Generated at: 2026-04-13T14:51:26.200230

// ignore_for_file: constant_identifier_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// All design system colors
abstract final class DSColors {

  // ── brand ──
  /// Main brand color — buttons, links, active states
  static const Color brandPrimary = Color(0xFF1A73E8);
  /// Light variant of primary — backgrounds, chips
  static const Color brandPrimaryLight = Color(0xFFE8F0FE);
  /// Darker variant — hover/pressed states
  static const Color brandPrimaryDark = Color(0xFF1557B0);
  /// Secondary accent — success, confirm
  static const Color brandSecondary = Color(0xFF34A853);
  static const Color brandSecondaryLight = Color(0xFFE6F4EA);
  /// Tertiary accent — warnings, highlights
  static const Color brandTertiary = Color(0xFFFBBC04);
  static const Color brandTertiaryLight = Color(0xFFFEF7E0);

  // ── neutral ──
  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral50 = Color(0xFFF8F9FA);
  static const Color neutral100 = Color(0xFFF1F3F4);
  static const Color neutral200 = Color(0xFFE8EAED);
  static const Color neutral300 = Color(0xFFDADCE0);
  static const Color neutral400 = Color(0xFFBDC1C6);
  static const Color neutral500 = Color(0xFF80868B);
  static const Color neutral600 = Color(0xFF5F6368);
  static const Color neutral700 = Color(0xFF3C4043);
  static const Color neutral800 = Color(0xFF202124);
  static const Color neutral900 = Color(0xFF000000);

  // ── semantic ──
  static const Color semanticSuccess = Color(0xFF34A853);
  static const Color semanticSuccessLight = Color(0xFFE6F4EA);
  static const Color semanticError = Color(0xFFEA4335);
  static const Color semanticErrorLight = Color(0xFFFCE8E6);
  static const Color semanticWarning = Color(0xFFFBBC04);
  static const Color semanticWarningLight = Color(0xFFFEF7E0);
  static const Color semanticInfo = Color(0xFF1A73E8);
  static const Color semanticInfoLight = Color(0xFFE8F0FE);

  // ── surface ──
  /// Main app background
  static const Color surfaceBackground = Color(0xFFFFFFFF);
  /// Cards, elevated surfaces
  static const Color surfaceSurface1 = Color(0xFFF8F9FA);
  /// Slightly elevated (modals, sheets)
  static const Color surfaceSurface2 = Color(0xFFF1F3F4);
  /// Scrim/overlay — includes alpha (CC = 80%)
  static const Color surfaceOverlay = Color(0xCC000000);

  // ── text ──
  /// Main body text
  static const Color textPrimary = Color(0xFF202124);
  /// Subtitles, captions, helper text
  static const Color textSecondary = Color(0xFF5F6368);
  static const Color textDisabled = Color(0xFFBDC1C6);
  /// Text on top of primary color
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnError = Color(0xFFFFFFFF);
  static const Color textLink = Color(0xFF1A73E8);

  // ── border ──
  static const Color borderDefault = Color(0xFFDADCE0);
  static const Color borderFocused = Color(0xFF1A73E8);
  static const Color borderError = Color(0xFFEA4335);
  static const Color borderDisabled = Color(0xFFE8EAED);
}

/// Font family references
abstract final class DSFontFamily {
  static const String sans = 'Inter';
  static const String mono = 'JetBrainsMono';
}

/// All text styles from the type scale
/// Font sizes scale with screen size via flutter_screenutil (.sp)
abstract final class DSTextStyle {
  static TextStyle get displayLarge => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 57.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.12,
    letterSpacing: -0.25,
  );
  static TextStyle get displayMedium => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 45.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.16,
    letterSpacing: 0.0,
  );
  static TextStyle get displaySmall => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 36.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.22,
    letterSpacing: 0.0,
  );
  static TextStyle get headlineLarge => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 32.0.sp,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: 0.0,
  );
  static TextStyle get headlineMedium => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 28.0.sp,
    fontWeight: FontWeight.w700,
    height: 1.29,
    letterSpacing: 0.0,
  );
  static TextStyle get headlineSmall => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 24.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.33,
    letterSpacing: 0.0,
  );
  static TextStyle get titleLarge => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 22.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.27,
    letterSpacing: 0.0,
  );
  static TextStyle get titleMedium => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.5,
    letterSpacing: 0.15,
  );
  static TextStyle get titleSmall => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );
  static TextStyle get bodyLarge => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0.5,
  );
  static TextStyle get bodyMedium => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.43,
    letterSpacing: 0.25,
  );
  static TextStyle get bodySmall => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.33,
    letterSpacing: 0.4,
  );
  static TextStyle get labelLarge => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );
  static TextStyle get labelMedium => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 12.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.33,
    letterSpacing: 0.5,
  );
  static TextStyle get labelSmall => TextStyle(
    fontFamily: DSFontFamily.sans,
    fontSize: 11.0.sp,
    fontWeight: FontWeight.w600,
    height: 1.45,
    letterSpacing: 0.5,
  );
  static TextStyle get monoMedium => TextStyle(
    fontFamily: DSFontFamily.mono,
    fontSize: 14.0.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0.0,
  );
}

/// Spacing scale — scales with screen width via .w
abstract final class DSSpacing {
  static double get s0 => 0.0.w;
  static double get s1 => 2.0.w;
  static double get s2 => 4.0.w;
  static double get s3 => 6.0.w;
  static double get s4 => 8.0.w;
  static double get s5 => 12.0.w;
  static double get s6 => 16.0.w;
  static double get s7 => 20.0.w;
  static double get s8 => 24.0.w;
  static double get s9 => 32.0.w;
  static double get s10 => 40.0.w;
  static double get s11 => 48.0.w;
  static double get s12 => 56.0.w;
  static double get s13 => 64.0.w;
  static double get s14 => 80.0.w;
  static double get s15 => 96.0.w;
}

/// Border radius values — scales proportionally via .r
abstract final class DSRadius {
  static double get none => 0.0.r;
  static BorderRadius get noneAll => BorderRadius.circular(0.0.r);
  static double get xs => 4.0.r;
  static BorderRadius get xsAll => BorderRadius.circular(4.0.r);
  static double get sm => 8.0.r;
  static BorderRadius get smAll => BorderRadius.circular(8.0.r);
  static double get md => 12.0.r;
  static BorderRadius get mdAll => BorderRadius.circular(12.0.r);
  static double get lg => 16.0.r;
  static BorderRadius get lgAll => BorderRadius.circular(16.0.r);
  static double get xl => 24.0.r;
  static BorderRadius get xlAll => BorderRadius.circular(24.0.r);
  static double get full => 9999.0.r;
  static BorderRadius get fullAll => BorderRadius.circular(9999.0.r);
  static double get r2xl => 32.0.r;
  static BorderRadius get r2xlAll => BorderRadius.circular(32.0.r);
}

/// Box shadow tokens — blur/offset scale via .r
abstract final class DSShadow {
  static const List<BoxShadow> none = [];
  static List<BoxShadow> get sm => [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 4.0.r,
      spreadRadius: 0.0.r,
      offset: Offset(0.0.r, 1.0.r),
    ),
  ];
  static List<BoxShadow> get md => [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 8.0.r,
      spreadRadius: 0.0.r,
      offset: Offset(0.0.r, 2.0.r),
    ),
  ];
  static List<BoxShadow> get lg => [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16.0.r,
      spreadRadius: 0.0.r,
      offset: Offset(0.0.r, 4.0.r),
    ),
  ];
  static List<BoxShadow> get xl => [
    BoxShadow(
      color: Color(0x29000000),
      blurRadius: 24.0.r,
      spreadRadius: -4.0.r,
      offset: Offset(0.0.r, 8.0.r),
    ),
  ];
}

/// Animation duration tokens
abstract final class DSDuration {
  static const Duration fast = Duration(milliseconds: 100);
  static const Duration normal = Duration(milliseconds: 200);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration slower = Duration(milliseconds: 500);
}

/// Icon size tokens — scales proportionally via .r
abstract final class DSIconSize {
  static double get xs => 16.0.r;
  static double get sm => 20.0.r;
  static double get md => 24.0.r;
  static double get lg => 32.0.r;
  static double get xl => 40.0.r;
  static double get n2xl => 48.0.r;
}

