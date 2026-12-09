import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Flattens nested translation maps into dotted keys ("menu.theme").
Set<String> _keys(Map<String, dynamic> map, [String prefix = '']) {
  return {
    for (final entry in map.entries)
      ...entry.value is Map<String, dynamic>
          ? _keys(entry.value as Map<String, dynamic>, '$prefix${entry.key}.')
          : {'$prefix${entry.key}'},
  };
}

Map<String, dynamic> _load(String code) {
  final file = File('assets/translations/$code.json');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

void main() {
  test('English and Bangla translations define the same keys', () {
    expect(_keys(_load('bn')), equals(_keys(_load('en'))));
  });
}
