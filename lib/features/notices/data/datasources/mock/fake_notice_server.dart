import 'dart:async';
import 'dart:convert';

import '../../../domain/repositories/notice_debug_controls.dart';
import '../../models/notice_dto.dart';
import '../local/read_state_store.dart';

/// A mock HTTP response.
class MockResponse {
  const MockResponse(this.statusCode, this.body);

  final int statusCode;
  final Map<String, Object?> body;
}

/// In-memory fake of the notices API (brief p.3 "Mock API" table).
///
/// | Call                         | Returns                                 |
/// |------------------------------|-----------------------------------------|
/// | `GET /notices`               | 200 `{server_time, notices: [...]}`     |
/// | `GET /notices?filter=unread` | 200, same shape, only `is_read: false`  |
/// | `POST /notices/{id}/read`    | 200 `{id, is_read: true}`               |
/// | `POST /notices/read-all`     | 200 `{updated: <count>}`                |
///
/// Read flags live in memory (the next GET returns the new state) and are
/// saved with [ReadStateStore], so they survive a restart (brief p.4).
/// Details the brief leaves open (D-09): debug failures answer 503, unknown
/// ids and routes answer 404.
class FakeNoticeServer implements NoticeDebugControls {
  FakeNoticeServer({
    required List<NoticeDto> seed,
    required ReadStateStore store,
  }) : _seed = List.unmodifiable(seed),
       _store = store,
       _isRead = {
         for (final notice in seed) notice.id: notice.isRead,
         // Saved flags win over the JSON defaults; unknown ids are ignored.
         for (final saved in store.load().entries)
           if (seed.any((notice) => notice.id == saved.key))
             saved.key: saved.value,
       };

  /// Builds the server from the `{"notices": [...]}` mock JSON.
  factory FakeNoticeServer.fromJson(
    String seedJson, {
    required ReadStateStore store,
  }) {
    final decoded = jsonDecode(seedJson) as Map<String, dynamic>;
    final notices = (decoded['notices'] as List<dynamic>)
        .map((json) => NoticeDto.fromJson(json as Map<String, dynamic>))
        .toList();
    return FakeNoticeServer(seed: notices, store: store);
  }

  final List<NoticeDto> _seed;
  final ReadStateStore _store;
  final Map<String, bool> _isRead;

  static final _markOnePath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  final _changes = StreamController<void>.broadcast(sync: true);
  bool _failNextLoad = false;
  bool _failNextSave = false;
  bool _returnEmptyList = false;

  @override
  Stream<void> get changes => _changes.stream;

  @override
  bool get failNextLoad => _failNextLoad;
  @override
  set failNextLoad(bool value) {
    _failNextLoad = value;
    _changes.add(null);
  }

  @override
  bool get failNextSave => _failNextSave;
  @override
  set failNextSave(bool value) {
    _failNextSave = value;
    _changes.add(null);
  }

  @override
  bool get returnEmptyList => _returnEmptyList;
  @override
  set returnEmptyList(bool value) {
    _returnEmptyList = value;
    _changes.add(null);
  }

  /// Answers one request.
  Future<MockResponse> handle(String method, Uri uri) async {
    final path = uri.path;
    if (method == 'GET' && path == '/notices') {
      return _getNotices(unreadOnly: uri.queryParameters['filter'] == 'unread');
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _markAllAsRead();
    }
    final markOne = _markOnePath.firstMatch(path);
    if (method == 'POST' && markOne != null) {
      return _markOne(
        Uri.decodeComponent(markOne.group(1)!),
        isRead: markOne.group(2) == 'read',
      );
    }
    return const MockResponse(404, {'error': 'not_found'});
  }

  MockResponse _getNotices({required bool unreadOnly}) {
    if (failNextLoad) {
      failNextLoad = false;
      return const MockResponse(503, {'error': 'simulated_failure'});
    }
    final notices = <Map<String, Object?>>[
      // Empty-state test (brief p.2, "Comment out the Mock API response"):
      // comment out the next line to answer with an empty notice list.
      if (!returnEmptyList) ..._noticesJson(unreadOnly: unreadOnly),
    ];
    return MockResponse(200, {
      'server_time': DateTime.now().toUtc().toIso8601String(),
      'notices': notices,
    });
  }

  Iterable<Map<String, Object?>> _noticesJson({required bool unreadOnly}) {
    return _seed
        .where((notice) => !unreadOnly || !_isRead[notice.id]!)
        .map((notice) => notice.copyWith(isRead: _isRead[notice.id]!).toJson());
  }

  /// `POST /notices/{id}/read` (brief) and `/unread` (swipe bonus, D-48).
  Future<MockResponse> _markOne(String id, {required bool isRead}) async {
    if (!_isRead.containsKey(id)) {
      return const MockResponse(404, {'error': 'not_found'});
    }
    if (failNextSave) {
      failNextSave = false;
      return const MockResponse(503, {'error': 'simulated_failure'});
    }
    await _update({id}, isRead: isRead);
    return MockResponse(200, {'id': id, 'is_read': isRead});
  }

  Future<MockResponse> _markAllAsRead() async {
    if (failNextSave) {
      failNextSave = false;
      return const MockResponse(503, {'error': 'simulated_failure'});
    }
    final unread = {
      for (final entry in _isRead.entries)
        if (!entry.value) entry.key,
    };
    await _update(unread, isRead: true);
    return MockResponse(200, {'updated': unread.length});
  }

  /// Sets [ids] to [isRead] in memory, then saves the full flag map.
  ///
  /// Memory is updated before the await, so overlapping saves always persist
  /// the latest flags. If saving fails, only these ids are reverted and the
  /// error propagates (the adapter answers 500).
  Future<void> _update(Set<String> ids, {required bool isRead}) async {
    final previous = {for (final id in ids) id: _isRead[id]!};
    for (final id in ids) {
      _isRead[id] = isRead;
    }
    try {
      await _store.save(Map.of(_isRead));
    } catch (_) {
      _isRead.addAll(previous);
      rethrow;
    }
  }
}
