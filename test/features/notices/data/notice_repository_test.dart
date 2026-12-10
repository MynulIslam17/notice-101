import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/core/network/connectivity_interceptor.dart';
import 'package:notice_101/features/notices/data/datasources/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/datasources/mock/fake_notice_server.dart';
import 'package:notice_101/features/notices/data/datasources/mock/mock_api_config.dart';
import 'package:notice_101/features/notices/data/datasources/mock/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/notice_data_module.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _seedJson = File('assets/data/notices.json').readAsStringSync();

/// Runs the full data chain: repository → Dio → connectivity interceptor →
/// mock adapter → fake server → local storage.
void main() {
  late SharedPreferences preferences;
  late bool online;
  late NoticeDataLayer data;

  NoticeDataLayer create() => NoticeDataLayer.create(
    seedJson: _seedJson,
    preferences: preferences,
    config: MockApiConfig.instant,
    isOnline: () async => online,
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    online = true;
    data = create();
  });

  Future<List<String>> unreadIds(NoticeDataLayer layer) async => [
    for (final n in await layer.repository.fetchNotices(unreadOnly: true)) n.id,
  ];

  test('fetches all 12 notices as entities', () async {
    final notices = await data.repository.fetchNotices();
    expect(notices, hasLength(12));
    final first = notices.firstWhere((n) => n.id == 'n_001');
    expect(first.category, NoticeCategory.classes);
    expect(first.titleBn, 'ক্লাসের সময় পরিবর্তন');
    expect(first.isRead, isFalse);
  });

  test('fetches only unread notices with the unread filter', () async {
    final unread = await data.repository.fetchNotices(unreadOnly: true);
    expect(unread, hasLength(7));
    expect(unread.every((n) => !n.isRead), isTrue);
  });

  test('markAsRead updates later fetches and survives a restart', () async {
    await data.repository.markAsRead('n_001');
    expect(await unreadIds(data), isNot(contains('n_001')));
    expect(await unreadIds(create()), isNot(contains('n_001')));
  });

  test(
    'markAllAsRead returns the number updated and survives a restart',
    () async {
      expect(await data.repository.markAllAsRead(), 7);
      expect(await data.repository.markAllAsRead(), 0);
      expect(await unreadIds(create()), isEmpty);
    },
  );

  test(
    'offline: load and saves fail with OfflineFailure, nothing changes',
    () async {
      online = false;
      await expectLater(
        data.repository.fetchNotices(),
        throwsA(isA<OfflineFailure>()),
      );
      await expectLater(
        data.repository.markAsRead('n_001'),
        throwsA(isA<OfflineFailure>()),
      );
      await expectLater(
        data.repository.markAllAsRead(),
        throwsA(isA<OfflineFailure>()),
      );

      online = true; // "Retry works after reconnecting" (brief p.2)
      expect(await unreadIds(data), hasLength(7));
    },
  );

  test('fail next load fails once with ServerFailure, then loads', () async {
    data.debugControls.failNextLoad = true;
    await expectLater(
      data.repository.fetchNotices(),
      throwsA(isA<ServerFailure>().having((f) => f.statusCode, 'status', 503)),
    );
    expect(await data.repository.fetchNotices(), hasLength(12));
  });

  test('fail next save fails one save, which is not persisted', () async {
    data.debugControls.failNextSave = true;
    await expectLater(
      data.repository.markAsRead('n_001'),
      throwsA(isA<ServerFailure>()),
    );
    expect(await unreadIds(create()), contains('n_001'));
    await data.repository.markAsRead('n_001'); // retry succeeds
    expect(await unreadIds(create()), isNot(contains('n_001')));
  });

  test('fail next save also applies to mark-all', () async {
    data.debugControls.failNextSave = true;
    await expectLater(
      data.repository.markAllAsRead(),
      throwsA(isA<ServerFailure>()),
    );
    expect(await unreadIds(create()), hasLength(7));
    expect(await data.repository.markAllAsRead(), 7);
  });

  test('return empty list gives no notices (not an error)', () async {
    data.debugControls.returnEmptyList = true;
    expect(await data.repository.fetchNotices(), isEmpty);
  });

  test('unknown id fails with ServerFailure(404)', () async {
    await expectLater(
      data.repository.markAsRead('n_999'),
      throwsA(isA<ServerFailure>().having((f) => f.statusCode, 'status', 404)),
    );
  });

  test('a storage failure becomes ServerFailure(500)', () async {
    final server = FakeNoticeServer.fromJson(
      _seedJson,
      store: _FailingStore(preferences),
    );
    final repository = NoticeRepositoryImpl(
      Dio(BaseOptions(baseUrl: 'https://notice101.invalid'))
        ..httpClientAdapter = MockNoticeAdapter(
          server,
          config: MockApiConfig.instant,
        ),
    );
    await expectLater(
      repository.markAsRead('n_001'),
      throwsA(isA<ServerFailure>().having((f) => f.statusCode, 'status', 500)),
    );
  });

  test('default delays: 5 s load, 500 ms save (D-03)', () {
    const config = MockApiConfig();
    expect(config.loadDelay, const Duration(seconds: 5));
    expect(config.saveDelay, const Duration(milliseconds: 500));
  });

  test('the adapter waits the configured delay before answering', () async {
    final slow = NoticeDataLayer.create(
      seedJson: _seedJson,
      preferences: preferences,
      config: const MockApiConfig(
        loadDelay: Duration(milliseconds: 300),
        saveDelay: Duration(milliseconds: 100),
      ),
      isOnline: () async => true,
    );
    final load = Stopwatch()..start();
    await slow.repository.fetchNotices();
    expect(load.elapsedMilliseconds, greaterThanOrEqualTo(300));

    final save = Stopwatch()..start();
    await slow.repository.markAsRead('n_001');
    expect(save.elapsedMilliseconds, greaterThanOrEqualTo(100));
    expect(save.elapsedMilliseconds, lessThan(300));
  });

  test('the connectivity interceptor rejects requests while offline', () async {
    final dio = Dio()
      ..interceptors.add(ConnectivityInterceptor(isOnline: () async => false));
    await expectLater(
      dio.get<void>('https://notice101.invalid/notices'),
      throwsA(
        isA<DioException>().having(
          (e) => e.type,
          'type',
          DioExceptionType.connectionError,
        ),
      ),
    );
  });
  test('markAsUnread updates later fetches (D-48)', () async {
    await data.repository.markAsUnread('n_002');
    expect(await unreadIds(data), contains('n_002'));
  });
}

class _FailingStore extends ReadStateStore {
  _FailingStore(super.preferences);

  @override
  Future<void> save(Map<String, bool> flags) async =>
      throw StateError('disk full');
}
