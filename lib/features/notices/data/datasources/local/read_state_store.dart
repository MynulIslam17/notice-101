import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves the read flags in local storage so they survive an app restart
/// (brief p.4, "Keep the Read State").
class ReadStateStore {
  ReadStateStore(this._preferences);

  static const _storageKey = 'notices.read_state';

  final SharedPreferences _preferences;

  /// The saved `{id: is_read}` flags, or an empty map if none (or unreadable).
  Map<String, bool> load() {
    final raw = _preferences.getString(_storageKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final entry in decoded.entries)
          if (entry.value is bool) entry.key: entry.value as bool,
      };
    } on FormatException {
      return {};
    } on TypeError {
      return {};
    }
  }

  /// Throws [StateError] if the platform reports the write failed.
  Future<void> save(Map<String, bool> flags) async {
    final saved = await _preferences.setString(_storageKey, jsonEncode(flags));
    if (!saved) throw StateError('Could not save read state');
  }
}
