import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice.dart';

part 'notice_repository.g.dart';

/// Contract for reading notices and saving read state.
///
/// Every method throws an `AppFailure` (core/errors) when it fails.
abstract interface class NoticeRepository {
  /// All notices, or only unread ones (`GET /notices?filter=unread`).
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Marks one notice as read (`POST /notices/{id}/read`).
  Future<void> markAsRead(String id);

  /// Marks one notice as unread (`POST /notices/{id}/unread`). An addition
  /// to the brief's API for the swipe bonus (O-02, D-48).
  Future<void> markAsUnread(String id);

  /// Marks every notice as read and returns how many changed
  /// (`POST /notices/read-all`).
  Future<int> markAllAsRead();
}

/// Overridden in `main()` with the data-layer implementation, so the
/// presentation layer depends on this contract only (brief p.3: "Screens never
/// import the data layer").
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider is overridden in main()');
}
