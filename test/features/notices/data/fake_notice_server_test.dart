import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/datasources/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/datasources/mock/fake_notice_server.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _seedJson = File('assets/data/notices.json').readAsStringSync();

Uri _uri(String path) => Uri.parse('https://notice101.invalid$path');

/// Exercises the raw mock API contract (brief p.3 table).
void main() {
  late SharedPreferences preferences;
  late FakeNoticeServer server;

  FakeNoticeServer newServer() =>
      FakeNoticeServer.fromJson(_seedJson, store: ReadStateStore(preferences));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    server = newServer();
  });

  List<Map<String, dynamic>> noticesOf(MockResponse response) =>
      (response.body['notices']! as List).cast<Map<String, dynamic>>();

  test('GET /notices → 200 {server_time, notices} with all notices', () async {
    final response = await server.handle('GET', _uri('/notices'));
    expect(response.statusCode, 200);
    expect(response.body.keys, unorderedEquals(['server_time', 'notices']));
    expect(
      DateTime.tryParse(response.body['server_time']! as String),
      isNotNull,
    );
    expect(noticesOf(response), hasLength(12));
  });

  test('GET /notices?filter=unread → only is_read: false', () async {
    final response = await server.handle('GET', _uri('/notices?filter=unread'));
    expect(response.statusCode, 200);
    expect(response.body.keys, unorderedEquals(['server_time', 'notices']));
    final notices = noticesOf(response);
    expect(notices, hasLength(7));
    expect(notices.every((n) => n['is_read'] == false), isTrue);
  });

  test(
    'POST /notices/{id}/read → 200 {id, is_read: true}; next GET reflects it',
    () async {
      final response = await server.handle('POST', _uri('/notices/n_001/read'));
      expect(response.statusCode, 200);
      expect(response.body, {'id': 'n_001', 'is_read': true});

      final unread = await server.handle('GET', _uri('/notices?filter=unread'));
      expect(noticesOf(unread).map((n) => n['id']), isNot(contains('n_001')));
      expect(noticesOf(unread), hasLength(6));
    },
  );

  test('POST /notices/read-all → 200 {updated: count}', () async {
    final first = await server.handle('POST', _uri('/notices/read-all'));
    expect(first.statusCode, 200);
    expect(first.body, {'updated': 7});

    final second = await server.handle('POST', _uri('/notices/read-all'));
    expect(second.body, {'updated': 0});

    final unread = await server.handle('GET', _uri('/notices?filter=unread'));
    expect(noticesOf(unread), isEmpty);
  });

  test('reads survive a restart (new server, same storage)', () async {
    await server.handle('POST', _uri('/notices/n_003/read'));
    final restarted = newServer();
    final unread = await restarted.handle(
      'GET',
      _uri('/notices?filter=unread'),
    );
    expect(noticesOf(unread).map((n) => n['id']), isNot(contains('n_003')));
    expect(noticesOf(unread), hasLength(6));
  });

  test('mark-all survives a restart', () async {
    await server.handle('POST', _uri('/notices/read-all'));
    final restarted = newServer();
    final unread = await restarted.handle(
      'GET',
      _uri('/notices?filter=unread'),
    );
    expect(noticesOf(unread), isEmpty);
  });

  test('fail next load: fails exactly once with 503, then resets', () async {
    server.failNextLoad = true;
    final failed = await server.handle('GET', _uri('/notices'));
    expect(failed.statusCode, 503);
    expect(server.failNextLoad, isFalse);
    expect((await server.handle('GET', _uri('/notices'))).statusCode, 200);
  });

  test('fail next save: single read fails once and changes nothing', () async {
    server.failNextSave = true;
    final failed = await server.handle('POST', _uri('/notices/n_001/read'));
    expect(failed.statusCode, 503);
    expect(server.failNextSave, isFalse);

    final unread = await newServer().handle(
      'GET',
      _uri('/notices?filter=unread'),
    );
    expect(noticesOf(unread), hasLength(7), reason: 'nothing persisted');
    expect(
      (await server.handle('POST', _uri('/notices/n_001/read'))).statusCode,
      200,
    );
  });

  test('fail next save: mark-all fails once and changes nothing', () async {
    server.failNextSave = true;
    final failed = await server.handle('POST', _uri('/notices/read-all'));
    expect(failed.statusCode, 503);
    expect(server.failNextSave, isFalse);
    final unread = await server.handle('GET', _uri('/notices?filter=unread'));
    expect(noticesOf(unread), hasLength(7));
  });

  test('return empty list: 200 with the same shape and no notices', () async {
    server.returnEmptyList = true;
    final response = await server.handle('GET', _uri('/notices'));
    expect(response.statusCode, 200);
    expect(response.body.keys, unorderedEquals(['server_time', 'notices']));
    expect(noticesOf(response), isEmpty);
  });

  test('unknown ids and routes answer 404', () async {
    expect(
      (await server.handle('POST', _uri('/notices/n_999/read'))).statusCode,
      404,
    );
    expect((await server.handle('GET', _uri('/unknown'))).statusCode, 404);
    expect((await server.handle('DELETE', _uri('/notices'))).statusCode, 404);
  });

  test('overlapping saves both persist', () async {
    await Future.wait([
      server.handle('POST', _uri('/notices/n_001/read')),
      server.handle('POST', _uri('/notices/n_003/read')),
    ]);
    final unread = await newServer().handle(
      'GET',
      _uri('/notices?filter=unread'),
    );
    final ids = noticesOf(unread).map((n) => n['id']);
    expect(ids, isNot(contains('n_001')));
    expect(ids, isNot(contains('n_003')));
  });

  test(
    'a successful overlapping save excludes a failed read after restart',
    () async {
      final store = _FailFirstStore(preferences);
      final overlapping = FakeNoticeServer.fromJson(_seedJson, store: store);
      final failedSave = expectLater(
        overlapping.handle('POST', _uri('/notices/n_001/read')),
        throwsStateError,
      );
      await store.firstWriteStarted.future;

      final successfulSave = overlapping.handle(
        'POST',
        _uri('/notices/n_003/read'),
      );
      store.failFirstWrite.complete();
      await failedSave;
      expect((await successfulSave).statusCode, 200);

      final live = await overlapping.handle(
        'GET',
        _uri('/notices?filter=unread'),
      );
      final restarted = await newServer().handle(
        'GET',
        _uri('/notices?filter=unread'),
      );
      final liveIds = noticesOf(live).map((notice) => notice['id']);
      final restartedIds = noticesOf(restarted).map((notice) => notice['id']);
      expect(liveIds, contains('n_001'));
      expect(liveIds, isNot(contains('n_003')));
      expect(restartedIds, unorderedEquals(liveIds));
    },
  );

  test('a failed storage write reverts the in-memory change', () async {
    final failing = FakeNoticeServer.fromJson(
      _seedJson,
      store: _FailingStore(preferences),
    );
    await expectLater(
      failing.handle('POST', _uri('/notices/n_001/read')),
      throwsStateError,
    );
    final unread = await failing.handle('GET', _uri('/notices?filter=unread'));
    expect(noticesOf(unread).map((n) => n['id']), contains('n_001'));
  });
  test('POST /notices/{id}/unread → 200 {id, is_read: false}; next GET and '
      'a restart reflect it (swipe bonus, D-48)', () async {
    final response = await server.handle('POST', _uri('/notices/n_002/unread'));
    expect(response.statusCode, 200);
    expect(response.body, {'id': 'n_002', 'is_read': false});

    final unread = await server.handle('GET', _uri('/notices?filter=unread'));
    expect(noticesOf(unread).map((n) => n['id']), contains('n_002'));
    final restarted = await newServer().handle(
      'GET',
      _uri('/notices?filter=unread'),
    );
    expect(noticesOf(restarted).map((n) => n['id']), contains('n_002'));
  });

  test('fail next save also applies to /unread', () async {
    server.failNextSave = true;
    final failed = await server.handle('POST', _uri('/notices/n_002/unread'));
    expect(failed.statusCode, 503);
    final all = await server.handle('GET', _uri('/notices'));
    expect(
      noticesOf(all).firstWhere((n) => n['id'] == 'n_002')['is_read'],
      isTrue,
    );
  });
}

class _FailingStore extends ReadStateStore {
  _FailingStore(super.preferences);

  @override
  Future<void> save(Map<String, bool> flags) async =>
      throw StateError('disk full');
}

class _FailFirstStore extends ReadStateStore {
  _FailFirstStore(super.preferences);

  final firstWriteStarted = Completer<void>();
  final failFirstWrite = Completer<void>();

  @override
  Future<void> save(Map<String, bool> flags) async {
    if (!firstWriteStarted.isCompleted) {
      firstWriteStarted.complete();
      await failFirstWrite.future;
      throw StateError('first storage write failed');
    }
    await super.save(flags);
  }
}
