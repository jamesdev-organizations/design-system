// ignore_for_file: avoid_print
/// BIZ Design System — Figma Sync Tool
///
/// Syncs design tokens between Figma Variables and tokens.json
///
/// Prerequisites:
///   1. Figma Personal Access Token (Settings → Account → Access tokens)
///   2. Figma file ID (from the URL: figma.com/file/{FILE_ID}/...)
///   3. Set env vars: FIGMA_TOKEN, FIGMA_FILE_ID
///
/// Usage:
///   # Pull from Figma → tokens.json  (Figma is source of truth)
///   dart run tools/figma_sync.dart pull
///
///   # Push tokens.json → Figma  (code is source of truth)
///   dart run tools/figma_sync.dart push
///
///   # Show diff between Figma and local tokens
///   dart run tools/figma_sync.dart diff
///
/// MCP Integration:
///   If you use the Figma MCP server in Claude Code, you can also run:
///   "Sync design tokens from Figma to Flutter" — Claude will invoke this script.
///
/// Figma Variables → Design Token mapping:
///   Figma Collection "Colors"     → tokens.json color.*
///   Figma Collection "Typography" → tokens.json typography.*
///   Figma Collection "Spacing"    → tokens.json spacing.*
///   Figma Collection "Radius"     → tokens.json radius.*

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

void main(List<String> args) async {
  final command = args.isNotEmpty ? args.first : 'help';

  final token  = Platform.environment['FIGMA_TOKEN'];
  final fileId = Platform.environment['FIGMA_FILE_ID'];

  if (command == 'help' || token == null || fileId == null) {
    _printHelp(missingEnv: token == null || fileId == null);
    return;
  }

  final syncer = FigmaSyncer(token: token, fileId: fileId);

  switch (command) {
    case 'pull':
      await syncer.pullFromFigma();
    case 'push':
      await syncer.pushToFigma();
    case 'diff':
      await syncer.showDiff();
    default:
      print('Unknown command: $command');
      _printHelp();
  }
}

void _printHelp({bool missingEnv = false}) {
  if (missingEnv) {
    print('⚠️  Missing environment variables:');
    print('   export FIGMA_TOKEN="figd_xxxx"');
    print('   export FIGMA_FILE_ID="xxxx"');
    print('');
  }
  print('Usage: dart run tools/figma_sync.dart <command>');
  print('Commands:');
  print('  pull  — Figma Variables → tokens.json');
  print('  push  — tokens.json → Figma Variables');
  print('  diff  — Show differences (no changes made)');
}

class FigmaSyncer {
  final String token;
  final String fileId;
  final String _base = 'https://api.figma.com/v1';

  FigmaSyncer({required this.token, required this.fileId});

  // ─── PULL: Figma → tokens.json ────────────────────────────────────────────
  Future<void> pullFromFigma() async {
    print('⬇️  Pulling from Figma...');

    final variables = await _getVariables();
    if (variables == null) return;

    final localTokens = _loadLocalTokens();
    final merged = _mergeFromFigma(localTokens, variables);

    _saveLocalTokens(merged);
    print('✅ tokens.json updated from Figma');
    print('   Run: dart run tools/generate_tokens.dart to regenerate Dart files');
  }

  // ─── PUSH: tokens.json → Figma ────────────────────────────────────────────
  Future<void> pushToFigma() async {
    print('⬆️  Pushing to Figma...');

    final localTokens = _loadLocalTokens();
    final payload = _buildFigmaVariablesPayload(localTokens);

    final response = await http.post(
      Uri.parse('$_base/files/$fileId/variables'),
      headers: {
        'X-Figma-Token': token,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      print('✅ Figma variables updated from tokens.json');
    } else {
      print('❌ Figma API error ${response.statusCode}: ${response.body}');
    }
  }

  // ─── DIFF ─────────────────────────────────────────────────────────────────
  Future<void> showDiff() async {
    print('🔍 Comparing Figma ↔ tokens.json...');

    final variables = await _getVariables();
    if (variables == null) return;

    final localTokens = _loadLocalTokens();
    final figmaFlat   = _flattenFigmaVariables(variables);
    final localFlat   = _flattenLocalTokens(localTokens);

    int diffs = 0;

    for (final key in {...figmaFlat.keys, ...localFlat.keys}) {
      final figmaVal = figmaFlat[key];
      final localVal = localFlat[key];

      if (figmaVal == localVal) continue;
      diffs++;

      if (figmaVal == null) {
        print('  + LOCAL ONLY  $key = $localVal');
      } else if (localVal == null) {
        print('  - FIGMA ONLY  $key = $figmaVal');
      } else {
        print('  ~ CONFLICT    $key');
        print('      Figma: $figmaVal');
        print('      Local: $localVal');
      }
    }

    if (diffs == 0) {
      print('✅ No differences — Figma and local tokens are in sync!');
    } else {
      print('\n$diffs difference(s) found.');
      print('Run "pull" to use Figma values, "push" to use local values.');
    }
  }

  // ─── Figma API ─────────────────────────────────────────────────────────────
  Future<Map<String, dynamic>?> _getVariables() async {
    final response = await http.get(
      Uri.parse('$_base/files/$fileId/variables/local'),
      headers: {'X-Figma-Token': token},
    );

    if (response.statusCode != 200) {
      print('❌ Figma API error ${response.statusCode}: ${response.body}');
      return null;
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  // ─── Token transformers ────────────────────────────────────────────────────

  /// Convert Figma Variables response → tokens.json shape
  Map<String, dynamic> _mergeFromFigma(
    Map<String, dynamic> local,
    Map<String, dynamic> figmaResponse,
  ) {
    final meta      = figmaResponse['meta'] as Map<String, dynamic>? ?? {};
    final variables = meta['variables'] as Map<String, dynamic>? ?? {};
    final collections = meta['variableCollections'] as Map<String, dynamic>? ?? {};

    // Build collection name lookup
    final collectionNames = <String, String>{};
    for (final col in collections.values) {
      final m = col as Map<String, dynamic>;
      collectionNames[m['id'] as String] = m['name'] as String;
    }

    final result = Map<String, dynamic>.from(local);

    for (final variable in variables.values) {
      final v = variable as Map<String, dynamic>;
      final name       = v['name'] as String;                 // e.g. "brand/primary"
      final colId      = v['variableCollectionId'] as String;
      final colName    = collectionNames[colId] ?? colId;     // e.g. "Colors"
      final valuesByMode = v['valuesByMode'] as Map<String, dynamic>;
      final firstValue = valuesByMode.values.first;

      _setNestedToken(result, colName, name, firstValue);
    }

    return result;
  }

  void _setNestedToken(
    Map<String, dynamic> tokens,
    String collectionName,
    String variableName,
    dynamic value,
  ) {
    final section = _collectionToSection(collectionName);
    if (section == null) return;

    final parts   = variableName.split('/');
    final tokenKey = parts.last;
    final groupKey = parts.length > 1 ? parts[parts.length - 2] : section;

    final sectionMap = tokens.putIfAbsent(section, () => <String, dynamic>{}) as Map<String, dynamic>;
    final groupMap   = sectionMap.putIfAbsent(groupKey, () => <String, dynamic>{}) as Map<String, dynamic>;

    groupMap[tokenKey] = {
      '\$value': _figmaValueToTokenValue(value, collectionName),
    };
  }

  String? _collectionToSection(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('color'))      return 'color';
    if (lower.contains('typography')) return 'typography';
    if (lower.contains('spacing'))    return 'spacing';
    if (lower.contains('radius'))     return 'radius';
    if (lower.contains('shadow'))     return 'shadow';
    return null;
  }

  dynamic _figmaValueToTokenValue(dynamic value, String collection) {
    if (value is Map) {
      // Figma RGBA color
      if (value.containsKey('r')) {
        final r = ((value['r'] as num) * 255).round();
        final g = ((value['g'] as num) * 255).round();
        final b = ((value['b'] as num) * 255).round();
        final a = value.containsKey('a') ? ((value['a'] as num) * 255).round() : 255;
        if (a < 255) {
          return '#${a.toRadixString(16).padLeft(2, '0').toUpperCase()}'
              '${r.toRadixString(16).padLeft(2, '0').toUpperCase()}'
              '${g.toRadixString(16).padLeft(2, '0').toUpperCase()}'
              '${b.toRadixString(16).padLeft(2, '0').toUpperCase()}';
        }
        return '#${r.toRadixString(16).padLeft(2, '0').toUpperCase()}'
            '${g.toRadixString(16).padLeft(2, '0').toUpperCase()}'
            '${b.toRadixString(16).padLeft(2, '0').toUpperCase()}';
      }
    }
    return value;
  }

  /// Build Figma Variables POST payload from tokens.json
  Map<String, dynamic> _buildFigmaVariablesPayload(Map<String, dynamic> tokens) {
    // This creates/updates Figma variable collections to match tokens.json
    // Figma API: POST /files/{id}/variables
    final variableCollections = <Map<String, dynamic>>[];
    final variables           = <Map<String, dynamic>>[];
    final variableModes       = <Map<String, dynamic>>[];

    _buildColorVariables(
      tokens['color'] as Map<String, dynamic>? ?? {},
      variableCollections,
      variables,
      variableModes,
    );

    return {
      'variableCollections': variableCollections,
      'variableModes':       variableModes,
      'variables':           variables,
      'variableValues':      [],
    };
  }

  void _buildColorVariables(
    Map<String, dynamic> colors,
    List<Map<String, dynamic>> collections,
    List<Map<String, dynamic>> variables,
    List<Map<String, dynamic>> modes,
  ) {
    collections.add({
      'action': 'CREATE',
      'id':     'vc_colors',
      'name':   'Colors',
    });
    modes.add({
      'action':               'CREATE',
      'id':                   'mode_light',
      'name':                 'Light',
      'variableCollectionId': 'vc_colors',
    });

    for (final group in colors.entries) {
      if (group.key.startsWith('\$')) continue;
      final groupMap = group.value as Map<String, dynamic>;
      for (final token in groupMap.entries) {
        if (token.key.startsWith('\$')) continue;
        final value = (token.value as Map)['\$value'];
        if (value is! String || !value.startsWith('#')) continue;

        final rgba = _hexToFigmaRgba(value);
        variables.add({
          'action':               'CREATE',
          'id':                   'var_${group.key}_${token.key}',
          'name':                 '${group.key}/${token.key}',
          'variableCollectionId': 'vc_colors',
          'resolvedType':         'COLOR',
          'valuesByMode': {
            'mode_light': rgba,
          },
        });
      }
    }
  }

  Map<String, dynamic> _hexToFigmaRgba(String hex) {
    hex = hex.replaceAll('#', '');
    int r, g, b;
    double a = 1.0;
    if (hex.length == 8) {
      a = int.parse(hex.substring(0, 2), radix: 16) / 255;
      r = int.parse(hex.substring(2, 4), radix: 16);
      g = int.parse(hex.substring(4, 6), radix: 16);
      b = int.parse(hex.substring(6, 8), radix: 16);
    } else {
      r = int.parse(hex.substring(0, 2), radix: 16);
      g = int.parse(hex.substring(2, 4), radix: 16);
      b = int.parse(hex.substring(4, 6), radix: 16);
    }
    return {
      'r': r / 255,
      'g': g / 255,
      'b': b / 255,
      'a': a,
    };
  }

  // ─── Flatten helpers for diff ──────────────────────────────────────────────
  Map<String, dynamic> _flattenFigmaVariables(Map<String, dynamic> figmaResponse) {
    final flat = <String, dynamic>{};
    final meta      = figmaResponse['meta'] as Map<String, dynamic>? ?? {};
    final variables = meta['variables'] as Map<String, dynamic>? ?? {};

    for (final v in variables.values) {
      final map  = v as Map<String, dynamic>;
      final name = map['name'] as String;
      final vals = map['valuesByMode'] as Map<String, dynamic>;
      if (vals.isNotEmpty) {
        flat[name] = _figmaValueToTokenValue(vals.values.first, '');
      }
    }
    return flat;
  }

  Map<String, dynamic> _flattenLocalTokens(Map<String, dynamic> tokens) {
    final flat = <String, dynamic>{};
    _flattenRecursive(tokens, '', flat);
    return flat;
  }

  void _flattenRecursive(
    Map<String, dynamic> map,
    String prefix,
    Map<String, dynamic> out,
  ) {
    for (final entry in map.entries) {
      if (entry.key.startsWith('\$')) continue;
      final key = prefix.isEmpty ? entry.key : '$prefix/${entry.key}';
      if (entry.value is Map<String, dynamic>) {
        final m = entry.value as Map<String, dynamic>;
        if (m.containsKey('\$value')) {
          out[key] = m['\$value'];
        } else {
          _flattenRecursive(m, key, out);
        }
      }
    }
  }

  // ─── File I/O ─────────────────────────────────────────────────────────────
  Map<String, dynamic> _loadLocalTokens() {
    final file = File('assets/design_tokens/tokens.json');
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }

  void _saveLocalTokens(Map<String, dynamic> tokens) {
    final file = File('assets/design_tokens/tokens.json');
    final encoder = JsonEncoder.withIndent('  ');
    file.writeAsStringSync(encoder.convert(tokens));
  }
}
