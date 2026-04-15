// ignore_for_file: avoid_print
/// BIZ Design System — Token Generator
///
/// Usage:
///   dart run tools/generate_tokens.dart
///
/// What it does:
///   1. Reads assets/design_tokens/tokens.json
///   2. Reads assets/design_tokens/components.json
///   3. Generates lib/core/tokens/design_tokens.dart (DO NOT edit manually)
///   4. Generates lib/core/tokens/component_tokens.dart (DO NOT edit manually)
///
/// Run this every time a designer updates the JSON files.

import 'dart:convert';
import 'dart:io';

void main() async {
  print('🎨 BIZ Design System — Token Generator');
  print('========================================');

  final tokensFile = File('assets/design_tokens/tokens.json');
  final componentsFile = File('assets/design_tokens/components.json');

  if (!tokensFile.existsSync()) {
    print('❌ tokens.json not found at ${tokensFile.path}');
    exit(1);
  }

  final tokensJson = jsonDecode(tokensFile.readAsStringSync()) as Map<String, dynamic>;
  final componentsJson = componentsFile.existsSync()
      ? jsonDecode(componentsFile.readAsStringSync()) as Map<String, dynamic>
      : <String, dynamic>{};

  final generator = TokenGenerator(tokensJson, componentsJson);

  // Generate design_tokens.dart
  final tokensOutput = generator.generateTokensDart();
  final tokensOutFile = File('lib/core/tokens/design_tokens.dart');
  tokensOutFile.writeAsStringSync(tokensOutput);
  print('✅ Generated: ${tokensOutFile.path}');

  // Generate component_tokens.dart
  final componentsOutput = generator.generateComponentTokensDart();
  final compOutFile = File('lib/core/tokens/component_tokens.dart');
  compOutFile.writeAsStringSync(componentsOutput);
  print('✅ Generated: ${compOutFile.path}');

  print('');
  print('Done! Run "flutter hot reload" or restart the app to see changes.');
}

class TokenGenerator {
  final Map<String, dynamic> tokens;
  final Map<String, dynamic> components;

  TokenGenerator(this.tokens, this.components);

  // ─── Resolve token references like {color.brand.primary} ──────────────────
  dynamic resolveRef(dynamic value) {
    if (value is! String) return value;
    final match = RegExp(r'^\{(.+)\}$').firstMatch(value);
    if (match == null) return value;
    final path = match.group(1)!.split('.');
    dynamic node = tokens;
    for (final key in path) {
      if (node is Map && node.containsKey(key)) {
        node = node[key];
      } else {
        return value; // unresolved — return as-is
      }
    }
    if (node is Map && node.containsKey('\$value')) {
      return resolveRef(node['\$value']);
    }
    return value;
  }

  // ─── Color helpers ─────────────────────────────────────────────────────────
  String hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) return 'Color(0xFF$hex)';
    if (hex.length == 8) return 'Color(0x$hex)';
    return 'Color(0xFF000000)';
  }

  String resolveColor(dynamic ref) {
    final resolved = resolveRef(ref);
    if (resolved is String && resolved.startsWith('#')) {
      return hexToColor(resolved);
    }
    return 'const Color(0xFF000000)';
  }

  // ─── Main Dart file generators ─────────────────────────────────────────────
  String generateTokensDart() {
    final buf = StringBuffer();
    buf.writeln(_header('design_tokens.dart', 'tokens.json'));
    buf.writeln("import 'package:flutter/material.dart';");
    buf.writeln('');

    _genColors(buf);
    _genTypography(buf);
    _genSpacing(buf);
    _genRadius(buf);
    _genShadow(buf);
    _genDuration(buf);
    _genIconSize(buf);

    return buf.toString();
  }

  String generateComponentTokensDart() {
    final buf = StringBuffer();
    buf.writeln(_header('component_tokens.dart', 'components.json'));
    buf.writeln('// ignore_for_file: unused_import');
    buf.writeln("import 'package:flutter/material.dart';");
    buf.writeln("import 'design_tokens.dart';");
    buf.writeln('');
    _genComponents(buf);
    return buf.toString();
  }

  // ─── Color class ──────────────────────────────────────────────────────────
  void _genColors(StringBuffer buf) {
    // Clear any content written before this call and rebuild the file header here.
    // (Historical: buf.clear() was used to restart; kept as single authoritative header.)
    buf.clear();
    buf.writeln('// GENERATED FILE — DO NOT EDIT MANUALLY');
    buf.writeln('// Source: assets/design_tokens/tokens.json');
    buf.writeln('// Run: dart run tools/generate_tokens.dart to regenerate');
    buf.writeln('// Generated at: ${DateTime.now().toIso8601String()}');
    buf.writeln('');
    buf.writeln('// ignore_for_file: constant_identifier_names');
    buf.writeln("import 'package:flutter/material.dart';");
    buf.writeln("import 'package:flutter_screenutil/flutter_screenutil.dart';");
    buf.writeln('');

    final colors = tokens['color'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// All design system colors');
    buf.writeln('abstract final class DSColors {');

    for (final group in colors.entries) {
      if (group.key.startsWith('\$')) continue;
      final groupMap = group.value as Map<String, dynamic>;
      buf.writeln('');
      buf.writeln('  // ── ${group.key} ──');
      for (final token in groupMap.entries) {
        if (token.key.startsWith('\$')) continue;
        final rawValue = (token.value as Map)['\$value'];
        final desc = (token.value as Map)['\$description'];
        if (desc != null) buf.writeln('  /// $desc');
        final dartName = _toDartName('${group.key}_${token.key}');
        final colorExpr = resolveColor(rawValue);
        buf.writeln('  static const Color $dartName = $colorExpr;');
      }
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Typography class ─────────────────────────────────────────────────────
  void _genTypography(StringBuffer buf) {
    final typo = tokens['typography'] as Map<String, dynamic>? ?? {};
    final families = (typo['fontFamily'] as Map<String, dynamic>? ?? {});
    final scale = (typo['scale'] as Map<String, dynamic>? ?? {});

    buf.writeln('/// Font family references');
    buf.writeln('abstract final class DSFontFamily {');
    for (final f in families.entries) {
      if (f.key.startsWith('\$')) continue;
      final val = (f.value as Map)['\$value'] as String;
      final name = _toDartName(f.key);
      buf.writeln("  static const String $name = '$val';");
    }
    buf.writeln('}');
    buf.writeln('');

    // TextStyle uses .sp for font size — cannot be const (runtime ScreenUtil value)
    buf.writeln('/// All text styles from the type scale');
    buf.writeln('/// Font sizes scale with screen size via flutter_screenutil (.sp)');
    buf.writeln('abstract final class DSTextStyle {');
    for (final style in scale.entries) {
      if (style.key.startsWith('\$')) continue;
      final v = (style.value as Map)['\$value'] as Map<String, dynamic>;
      final name = _toDartName(style.key);
      final size = v['size'];
      final weight = v['weight'] ?? 400;
      final height = v['height'] ?? 1.5;
      final ls = v['letterSpacing'] ?? 0.0;
      final family = v['family'] == 'mono'
          ? 'DSFontFamily.mono'
          : 'DSFontFamily.sans';
      final fw = _fontWeight(weight as int);
      buf.writeln('  static TextStyle get $name => TextStyle(');
      buf.writeln('    fontFamily: $family,');
      buf.writeln('    fontSize: ${size.toDouble()}.sp,');
      buf.writeln('    fontWeight: $fw,');
      buf.writeln('    height: ${height.toDouble()},');
      buf.writeln('    letterSpacing: ${ls.toDouble()},');
      buf.writeln('  );');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Spacing ───────────────────────────────────────────────────────────────
  void _genSpacing(StringBuffer buf) {
    final spacing = tokens['spacing'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// Spacing scale — scales with screen width via .w');
    buf.writeln('abstract final class DSSpacing {');
    for (final s in spacing.entries) {
      if (s.key.startsWith('\$')) continue;
      final val = (s.value as Map)['\$value'];
      final name = 's${s.key}';
      buf.writeln('  static double get $name => ${val.toDouble()}.w;');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Radius ────────────────────────────────────────────────────────────────
  void _genRadius(StringBuffer buf) {
    final radius = tokens['radius'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// Border radius values — scales proportionally via .r');
    buf.writeln('abstract final class DSRadius {');
    for (final r in radius.entries) {
      if (r.key.startsWith('\$')) continue;
      final val = (r.value as Map)['\$value'];
      final name = _toDartName(r.key);
      final double v = (val as num).toDouble();
      buf.writeln('  static double get $name => $v.r;');
      buf.writeln('  static BorderRadius get ${name}All => BorderRadius.circular($v.r);');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Shadow ────────────────────────────────────────────────────────────────
  void _genShadow(StringBuffer buf) {
    final shadow = tokens['shadow'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// Box shadow tokens — blur/offset scale via .r');
    buf.writeln('abstract final class DSShadow {');
    // none is a special case — always empty
    buf.writeln('  static const List<BoxShadow> none = [];');
    for (final s in shadow.entries) {
      if (s.key.startsWith('\$')) continue;
      if (s.key == 'none') continue; // handled above
      final v = (s.value as Map)['\$value'] as Map<String, dynamic>;
      final name = _toDartName(s.key);
      final blur = (v['blur'] as num).toDouble();
      final spread = (v['spread'] as num).toDouble();
      final dx = (v['offsetX'] as num).toDouble();
      final dy = (v['offsetY'] as num).toDouble();
      final color = resolveColor(v['color']);
      buf.writeln('  static List<BoxShadow> get $name => [');
      buf.writeln('    BoxShadow(');
      buf.writeln('      color: $color,');
      buf.writeln('      blurRadius: $blur.r,');
      buf.writeln('      spreadRadius: $spread.r,');
      buf.writeln('      offset: Offset($dx.r, $dy.r),');
      buf.writeln('    ),');
      buf.writeln('  ];');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Duration ─────────────────────────────────────────────────────────────
  void _genDuration(StringBuffer buf) {
    final dur = tokens['duration'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// Animation duration tokens');
    buf.writeln('abstract final class DSDuration {');
    for (final d in dur.entries) {
      if (d.key.startsWith('\$')) continue;
      final val = (d.value as Map)['\$value'];
      final name = _toDartName(d.key);
      buf.writeln('  static const Duration $name = Duration(milliseconds: $val);');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Icon Sizes ───────────────────────────────────────────────────────────
  void _genIconSize(StringBuffer buf) {
    final icon = tokens['icon'] as Map<String, dynamic>? ?? {};
    buf.writeln('/// Icon size tokens — scales proportionally via .r');
    buf.writeln('abstract final class DSIconSize {');
    for (final i in icon.entries) {
      if (i.key.startsWith('\$')) continue;
      final val = (i.value as Map)['\$value'];
      final name = _toDartName(i.key);
      buf.writeln('  static double get $name => ${(val as num).toDouble()}.r;');
    }
    buf.writeln('}');
    buf.writeln('');
  }

  // ─── Component Tokens ─────────────────────────────────────────────────────
  void _genComponents(StringBuffer buf) {
    buf.writeln('/// Component-level design tokens');
    buf.writeln('/// Visual properties resolved from components.json');
    buf.writeln('///');
    buf.writeln('/// ACTION slots (marked __DEV_ACTION__) are implemented');
    buf.writeln('/// as callbacks in each widget — see lib/core/widgets/');
    buf.writeln('');

    for (final comp in components.entries) {
      if (comp.key.startsWith('\$')) continue;
      final name = _toClassName(comp.key);
      buf.writeln('abstract final class DS${name}Tokens {');
      _writeTokenMap(buf, comp.value as Map<String, dynamic>, '  ');
      buf.writeln('}');
      buf.writeln('');
    }
  }

  void _writeTokenMap(StringBuffer buf, Map<String, dynamic> map, String indent) {
    for (final entry in map.entries) {
      if (entry.key.startsWith('\$')) continue;
      if (entry.value is Map<String, dynamic>) {
        final nested = entry.value as Map<String, dynamic>;
        if (nested.containsKey('\$value') || nested.containsKey('\$description')) {
          // leaf token — skip (complex objects handled in widgets directly)
        } else {
          buf.writeln('$indent// ${entry.key}');
        }
      }
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
  String _toDartName(String key) {
    // color.brand.primary → brandPrimary, 2xl → r2xl, etc.
    final parts = key.split(RegExp(r'[-_.]'));
    if (parts.isEmpty) return key;
    final first = _sanitizeFirst(parts.first);
    final rest = parts.skip(1).map(_capitalize).join('');
    return first + rest;
  }

  String _toClassName(String key) {
    return key.split(RegExp(r'[-_]')).map(_capitalize).join('');
  }

  String _sanitizeFirst(String s) {
    if (s.startsWith(RegExp(r'\d'))) return 'n$s';
    return s;
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  String _fontWeight(int w) {
    const map = {
      100: 'FontWeight.w100',
      200: 'FontWeight.w200',
      300: 'FontWeight.w300',
      400: 'FontWeight.w400',
      500: 'FontWeight.w500',
      600: 'FontWeight.w600',
      700: 'FontWeight.w700',
      800: 'FontWeight.w800',
      900: 'FontWeight.w900',
    };
    return map[w] ?? 'FontWeight.w400';
  }

  String _header(String dartFile, String sourceFile) => '''
// GENERATED FILE — DO NOT EDIT MANUALLY
// Source: assets/design_tokens/$sourceFile
// Run: dart run tools/generate_tokens.dart to regenerate
// Generated at: ${DateTime.now().toIso8601String()}
''';
}
