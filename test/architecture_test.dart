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

  // Approved folder organization (MASTER_INSTRUCTIONS.md §11, D-55).
  const allowedFolders = {
    'lib/app': {'settings', 'theme', 'localization', 'routing'},
    'lib/core': {'errors', 'network', 'storage'},
  };
  const allowedLayerFolders = {
    'data': {'datasources', 'models', 'repositories'},
    'domain': {'entities', 'repositories'},
    'presentation': {
      'controllers',
      'layouts',
      'screens',
      'formatters',
      'widgets',
    },
  };

  Set<String> folderNames(Directory dir) => dir
      .listSync()
      .whereType<Directory>()
      .map((d) => d.uri.pathSegments.where((s) => s.isNotEmpty).last)
      .toSet();

  Set<String> fileNames(Directory dir) => dir
      .listSync()
      .whereType<File>()
      .map((f) => f.uri.pathSegments.last)
      .toSet();

  test('app/ and core/ use only the approved folders', () {
    for (final MapEntry(key: path, value: allowed) in allowedFolders.entries) {
      expect(
        folderNames(Directory(path)).difference(allowed),
        isEmpty,
        reason: path,
      );
    }
    expect(fileNames(Directory('lib/app')), {'app.dart'});
    expect(fileNames(Directory('lib/core')), isEmpty);
  });

  test('feature layers use only the approved folders', () {
    for (final feature in features) {
      for (final MapEntry(key: layer, value: allowed)
          in allowedLayerFolders.entries) {
        final dir = Directory('${feature.path}/$layer');
        if (!dir.existsSync()) continue;
        expect(folderNames(dir).difference(allowed), isEmpty, reason: dir.path);
        // Only the data layer has one file at its root: the composition
        // entry point that main() uses (`<feature>_data_layer.dart`).
        final looseFiles = fileNames(dir);
        if (layer == 'data') {
          expect(
            looseFiles.every((name) => name.endsWith('_data_layer.dart')),
            isTrue,
            reason: '${dir.path}: $looseFiles',
          );
        } else {
          expect(looseFiles, isEmpty, reason: dir.path);
        }
      }
      final datasources = Directory('${feature.path}/data/datasources');
      if (datasources.existsSync()) {
        expect(folderNames(datasources).difference({'local', 'mock'}), isEmpty);
      }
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
