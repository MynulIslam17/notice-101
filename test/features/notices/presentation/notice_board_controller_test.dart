import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/errors/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_state.dart';

Notice _notice(
  String id, {
  required bool isRead,
  int hour = 9,
  NoticeCategory category = NoticeCategory.general,
}) => Notice(
  id: id,
  category: category,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: Duration(hours: hour),
  isRead: isRead,
);

/// In-memory repository whose saves can be held open with [gate].
class _FakeRepository implements NoticeRepository {
  _FakeRepository(this.notices);

  List<Notice> notices;
  Completer<void>? gate;
  AppFailure? failNextLoad;
  AppFailure? failNextSave;
  int fetchCalls = 0;
  int markAsReadCalls = 0;
  int markAllCalls = 0;
  int markAsUnreadCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    fetchCalls++;
    final failure = failNextLoad;
    failNextLoad = null;
    if (failure != null) throw failure;
    return [
      for (final n in notices)
        if (!unreadOnly || !n.isRead) n,
    ];
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    await gate?.future;
    _throwIfFailing();
    notices = [
      for (final n in notices) n.id == id ? n.copyWith(isRead: true) : n,
    ];
  }

  @override
  Future<void> markAsUnread(String id) async {
    markAsUnreadCalls++;
    await gate?.future;
    _throwIfFailing();
    notices = [
      for (final n in notices) n.id == id ? n.copyWith(isRead: false) : n,
    ];
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCalls++;
    await gate?.future;
    _throwIfFailing();
    final count = notices.where((n) => !n.isRead).length;
    notices = [for (final n in notices) n.copyWith(isRead: true)];
    return count;
  }

  void _throwIfFailing() {
    final failure = failNextSave;
    failNextSave = null;
    if (failure != null) throw failure;
  }
}

void main() {
  late _FakeRepository repository;
  late ProviderContainer container;

  setUp(() {
    repository = _FakeRepository([
      _notice('a', isRead: false, hour: 8, category: NoticeCategory.exams),
      _notice('b', isRead: true, hour: 10, category: NoticeCategory.classes),
      _notice('c', isRead: false, hour: 12, category: NoticeCategory.exams),
    ]);
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    container.listen(noticeBoardControllerProvider, (_, _) {});
  });

  NoticeBoardController controller() =>
      container.read(noticeBoardControllerProvider.notifier);
  NoticeBoardState board() =>
      container.read(noticeBoardControllerProvider).requireValue;
  Future<NoticeBoardState> loaded() =>
      container.read(noticeBoardControllerProvider.future);
  bool isRead(String id) =>
      board().notices.firstWhere((n) => n.id == id).isRead;

  test('loads notices newest first with the unread count', () async {
    final state = await loaded();
    expect(state.notices.map((n) => n.id), ['c', 'b', 'a']);
    expect(state.unreadCount, 2);
  });

  test('opening an unread notice expands it and marks it read before the '
      'save completes', () async {
    await loaded();
    repository.gate = Completer<void>();

    final result = controller().toggleExpanded('a');
    expect(board().expandedIds, contains('a'));
    expect(isRead('a'), isTrue, reason: 'optimistic');
    expect(board().unreadCount, 1, reason: 'badge counts down at once');
    expect(board().pendingIds, contains('a'));

    repository.gate!.complete();
    expect(await result, isNull);
    expect(board().pendingIds, isEmpty);
    expect(isRead('a'), isTrue);
  });

  test('double taps send a single save', () async {
    await loaded();
    repository.gate = Completer<void>();
    final first = controller().markAsRead('a');
    final second = controller().markAsRead('a');
    repository.gate!.complete();
    await Future.wait([first, second]);
    expect(repository.markAsReadCalls, 1);
  });

  test('opening a read notice changes no count and sends no save', () async {
    await loaded();
    await controller().toggleExpanded('b');
    expect(board().expandedIds, contains('b'));
    expect(board().unreadCount, 2);
    expect(repository.markAsReadCalls, 0);
  });

  test('a failed save rolls back, collapses, and Retry succeeds', () async {
    await loaded();
    repository.failNextSave = const ServerFailure(503);

    final failure = await controller().toggleExpanded('a');
    expect(failure, isA<ServerFailure>());
    expect(isRead('a'), isFalse);
    expect(board().unreadCount, 2);
    expect(board().expandedIds, isNot(contains('a')));
    expect(board().pendingIds, isEmpty);

    expect(await controller().markAsRead('a'), isNull); // Retry
    expect(isRead('a'), isTrue);
    expect(board().unreadCount, 1);
  });

  test('mark all read is optimistic and confirmed on success', () async {
    await loaded();
    repository.gate = Completer<void>();
    final result = controller().markAllAsRead();
    expect(board().unreadCount, 0);
    expect(board().markAllInFlight, isTrue);
    expect(board().canMarkAllAsRead, isFalse);

    repository.gate!.complete();
    expect(await result, isNull);
    expect(board().markAllInFlight, isFalse);
    expect(board().pendingIds, isEmpty);
    expect(board().unreadCount, 0);
  });

  test(
    'a failed mark all restores exactly the previously unread notices',
    () async {
      await loaded();
      repository.failNextSave = const OfflineFailure();
      final failure = await controller().markAllAsRead();
      expect(failure, isA<OfflineFailure>());
      expect(isRead('a'), isFalse);
      expect(isRead('c'), isFalse);
      expect(isRead('b'), isTrue, reason: 'was already read');
      expect(board().unreadCount, 2);
      expect(board().markAllInFlight, isFalse);

      expect(await controller().markAllAsRead(), isNull); // Retry
      expect(board().unreadCount, 0);
    },
  );

  test('repeated mark all taps send a single request', () async {
    await loaded();
    repository.gate = Completer<void>();
    final first = controller().markAllAsRead();
    final second = controller().markAllAsRead();
    repository.gate!.complete();
    await Future.wait([first, second]);
    expect(repository.markAllCalls, 1);
  });

  test('mark all waits while a single save is in flight (D-30)', () async {
    await loaded();
    repository.gate = Completer<void>();
    final single = controller().markAsRead('a');
    expect(board().canMarkAllAsRead, isFalse);
    expect(await controller().markAllAsRead(), isNull);
    expect(repository.markAllCalls, 0);
    repository.gate!.complete();
    await single;
    expect(board().canMarkAllAsRead, isTrue);
  });

  test('the Unread filter keeps an opened notice visible until the filter '
      'changes (D-13)', () async {
    await loaded();
    controller().setFilter(NoticeFilter.unread);
    expect(board().visibleNotices.map((n) => n.id), ['c', 'a']);

    await controller().toggleExpanded('a');
    expect(isRead('a'), isTrue);
    expect(board().visibleNotices.map((n) => n.id), ['c', 'a']);

    controller().setFilter(NoticeFilter.all);
    controller().setFilter(NoticeFilter.unread);
    expect(board().visibleNotices.map((n) => n.id), ['c']);
  });

  test('refresh keeps pending optimistic reads over the fresh data', () async {
    await loaded();
    repository.gate = Completer<void>();
    final save = controller().markAsRead('a');

    expect(await controller().refresh(), isNull);
    expect(repository.fetchCalls, 2);
    expect(isRead('a'), isTrue, reason: 'still pending, so still read');

    repository.gate!.complete();
    await save;
    expect(isRead('a'), isTrue);
  });

  test('refresh returns the failure and keeps the current list', () async {
    await loaded();
    repository.failNextLoad = const OfflineFailure();
    expect(await controller().refresh(), isA<OfflineFailure>());
    expect(board().notices, hasLength(3));
  });

  test('a failed load shows an error without automatic retries, and '
      'retryLoad recovers', () async {
    repository.failNextLoad = const ServerFailure(503);
    final failing = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(failing.dispose);
    failing.listen(noticeBoardControllerProvider, (_, _) {});

    await expectLater(
      failing.read(noticeBoardControllerProvider.future),
      throwsA(isA<ServerFailure>()),
    );
    // The shared setUp container fetched too, so count from the failure on.
    final callsAfterFailure = repository.fetchCalls;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(
      repository.fetchCalls,
      callsAfterFailure,
      reason: 'no automatic retry',
    );
    expect(failing.read(noticeBoardControllerProvider).hasError, isTrue);

    failing.read(noticeBoardControllerProvider.notifier).retryLoad();
    final state = await failing.read(noticeBoardControllerProvider.future);
    expect(state.notices, hasLength(3));
  });

  group('category filter (O-01)', () {
    test('shows one category, combines with Unread, and toggles off', () async {
      await loaded();
      controller().setCategory(NoticeCategory.exams);
      expect(board().visibleNotices.map((n) => n.id), ['c', 'a']);

      controller().setFilter(NoticeFilter.unread);
      controller().setCategory(NoticeCategory.classes);
      expect(board().visibleNotices, isEmpty, reason: 'b is read');

      controller().setCategory(NoticeCategory.classes);
      expect(board().category, isNull, reason: 'tapping again clears it');
      expect(board().visibleNotices.map((n) => n.id), ['c', 'a']);
    });

    test('the unread badge stays the overall count', () async {
      await loaded();
      controller().setCategory(NoticeCategory.classes);
      expect(board().unreadCount, 2);
    });
  });

  group('mark as unread (O-02)', () {
    test('is optimistic, closes the notice and is confirmed', () async {
      await loaded();
      await controller().toggleExpanded('b');
      repository.gate = Completer<void>();

      final result = controller().markAsUnread('b');
      expect(isRead('b'), isFalse, reason: 'optimistic');
      expect(board().expandedIds, isNot(contains('b')));
      expect(board().pendingUnreadIds, contains('b'));
      expect(board().canMarkAllAsRead, isFalse, reason: 'save in flight');

      repository.gate!.complete();
      expect(await result, isNull);
      expect(board().pendingUnreadIds, isEmpty);
      expect(repository.notices.firstWhere((n) => n.id == 'b').isRead, false);
    });

    test('a failed save rolls back to read', () async {
      await loaded();
      repository.failNextSave = const ServerFailure(503);
      expect(await controller().markAsUnread('b'), isA<AppFailure>());
      expect(isRead('b'), isTrue);
      expect(board().pendingUnreadIds, isEmpty);
    });

    test('double swipes send one save; unread notices are ignored', () async {
      await loaded();
      repository.gate = Completer<void>();
      final first = controller().markAsUnread('b');
      final second = controller().markAsUnread('b');
      final readAgain = controller().markAsRead('b');
      repository.gate!.complete();
      await Future.wait([first, second, readAgain]);
      expect(repository.markAsUnreadCalls, 1);
      expect(repository.markAsReadCalls, 0, reason: 'b was saving');
      expect(await controller().markAsUnread('a'), isNull);
      expect(repository.markAsUnreadCalls, 1);
    });

    test('refresh keeps a pending unread over the fresh data', () async {
      await loaded();
      repository.gate = Completer<void>();
      final pending = controller().markAsUnread('b');
      final refreshed = controller().refresh();
      await Future<void>.delayed(Duration.zero);
      await refreshed;
      expect(isRead('b'), isFalse);
      repository.gate!.complete();
      await pending;
    });

    test(
      'a swiped-read notice leaves the Unread list (keepVisible: false)',
      () async {
        await loaded();
        controller().setFilter(NoticeFilter.unread);
        await controller().markAsRead('a', keepVisible: false);
        expect(board().visibleNotices.map((n) => n.id), ['c']);
      },
    );
  });
}
