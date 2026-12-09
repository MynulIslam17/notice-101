import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Brief p.3: "Folders per feature: `features/<name>/{data,domain,presentation}`.
/// Screens never import the data layer."
void main() {
  final features = Directory('lib/features')
      .listSync()
      .whereType<Directory>()
      .toList();

  test('features have no layers beyond data, domain and presentation', () {
    for (final feature in features) {
      final layers = feature
          .listSync()
          .whereType<Directory>()
          .map((dir) => dir.uri.pathSegments.where((s) => s.isNotEmpty).last)
          .toSet();
      expect(
        layers.difference({'data', 'domain', 'presentation'}),
        isEmpty,
        reason: feature.path,
      );
    }
  });

  test('presentation never imports the data layer', () {
    final importPattern = RegExp(r'''^import\s+['"]([^'"]+)['"]''');
    final violations = <String>[];
    for (final feature in features) {
      final presentation = Directory('${feature.path}/presentation');
      if (!presentation.existsSync()) continue;
      for (final file in presentation.listSync(recursive: true)) {
        if (file is! File || !file.path.endsWith('.dart')) continue;
        for (final line in file.readAsLinesSync()) {
          final match = importPattern.firstMatch(line.trim());
          if (match != null && match.group(1)!.contains('/data/')) {
            violations.add('${file.path}: ${match.group(1)}');
          }
        }
      }
    }
    expect(violations, isEmpty);
  });

  test('domain never imports data or presentation', () {
    final violations = <String>[];
    for (final feature in features) {
      final domain = Directory('${feature.path}/domain');
      if (!domain.existsSync()) continue;
      for (final file in domain.listSync(recursive: true)) {
        if (file is! File || !file.path.endsWith('.dart')) continue;
        final source = file.readAsStringSync();
        if (source.contains('/data/') || source.contains('/presentation/')) {
          violations.add(file.path);
        }
      }
    }
    expect(violations, isEmpty);
  });
}
