import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import 'notice_board_state.dart';

part 'notice_board_controller.g.dart';

/// Riverpod 3 retries failed providers automatically by default. A failed
/// load must instead show the error state with a Retry action (brief p.2), so
/// automatic retries are off.
Duration? _noAutomaticRetry(int retryCount, Object error) => null;

/// State and actions of the notice board.
///
/// Actions that save return the [AppFailure] when the save failed (after the
/// rollback), so the UI can offer Retry; they return null otherwise.
@Riverpod(retry: _noAutomaticRetry)
class NoticeBoardController extends _$NoticeBoardController {
  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeBoardState> build() async {
    final notices = await ref.watch(noticeRepositoryProvider).fetchNotices();
    return NoticeBoardState(notices: _newestFirst(notices));
  }

  /// Retries a failed initial load (error state "Retry").
  void retryLoad() => ref.invalidateSelf();

  /// Pull to refresh: reloads while keeping the current list on screen.
  /// Pending optimistic reads are re-applied over the fresh data.
  Future<AppFailure?> refresh() async {
    if (state.value == null) {
      retryLoad();
      return null;
    }
    try {
      final fresh = await _repository.fetchNotices();
      if (!ref.mounted) return null;
      final current = state.requireValue;
      _emit(
        current.copyWith(
          notices: _withRead(
            _withRead(_newestFirst(fresh), current.pendingIds, isRead: true),
            current.pendingUnreadIds,
            isRead: false,
          ),
          keepVisibleIds: const {},
        ),
      );
      return null;
    } on AppFailure catch (failure) {
      return failure;
    }
  }

  void setFilter(NoticeFilter filter) {
    final current = state.value;
    if (current == null || current.filter == filter) return;
    _emit(current.copyWith(filter: filter, keepVisibleIds: const {}));
  }

  /// Selects a category chip (O-01); null or the selected one clears it.
  void setCategory(NoticeCategory? category) {
    final current = state.value;
    if (current == null) return;
    final next = current.category == category ? null : category;
    _emit(current.copyWith(category: next, keepVisibleIds: const {}));
  }

  /// Opens or closes a notice in place. Opening an unread notice marks it
  /// read immediately (brief p.2).
  Future<AppFailure?> toggleExpanded(String id) async {
    final current = state.value;
    if (current == null) return null;
    if (current.expandedIds.contains(id)) {
      _emit(
        current.copyWith(expandedIds: {...current.expandedIds}..remove(id)),
      );
      return null;
    }
    _emit(current.copyWith(expandedIds: {...current.expandedIds, id}));
    return markAsRead(id);
  }

  /// Optimistically marks one notice read, rolling back if the save fails.
  /// Also used by the snackbar's Retry and by swipe / Undo (O-02).
  ///
  /// [keepVisible]: under the Unread filter the notice stays on screen while
  /// it is read (D-13). A swipe passes false, so the notice leaves the Unread
  /// list like a dismissed item; Undo brings it back.
  Future<AppFailure?> markAsRead(String id, {bool keepVisible = true}) async {
    final current = state.value;
    if (current == null) return null;
    final notice = _find(current, id);
    if (notice == null || notice.isRead || current.isSaving(id)) {
      return null; // Already read, unknown, or a double tap.
    }

    _emit(
      current.copyWith(
        notices: _withRead(current.notices, {id}, isRead: true),
        pendingIds: {...current.pendingIds, id},
        keepVisibleIds: keepVisible
            ? {
                ...current.keepVisibleIds,
                if (current.filter == NoticeFilter.unread) id,
              }
            : ({...current.keepVisibleIds}..remove(id)),
      ),
    );

    try {
      await _repository.markAsRead(id);
      if (!ref.mounted) return null;
      final latest = state.requireValue;
      _emit(latest.copyWith(pendingIds: {...latest.pendingIds}..remove(id)));
      return null;
    } on AppFailure catch (failure) {
      if (!ref.mounted) return failure;
      final latest = state.requireValue;
      // Rollback: unread again and collapsed, as in wireframe 3 (A-12).
      _emit(
        latest.copyWith(
          notices: _withRead(latest.notices, {id}, isRead: false),
          pendingIds: {...latest.pendingIds}..remove(id),
          expandedIds: {...latest.expandedIds}..remove(id),
          keepVisibleIds: {...latest.keepVisibleIds}..remove(id),
        ),
      );
      return failure;
    }
  }

  /// Optimistically marks one notice unread (swipe / Undo, O-02), rolling
  /// back if the save fails. The notice closes: an open notice is a read one.
  Future<AppFailure?> markAsUnread(String id) async {
    final current = state.value;
    if (current == null || current.markAllInFlight) return null;
    final notice = _find(current, id);
    if (notice == null || !notice.isRead || current.isSaving(id)) {
      return null; // Already unread, unknown, or a double swipe.
    }

    _emit(
      current.copyWith(
        notices: _withRead(current.notices, {id}, isRead: false),
        pendingUnreadIds: {...current.pendingUnreadIds, id},
        expandedIds: {...current.expandedIds}..remove(id),
      ),
    );

    try {
      await _repository.markAsUnread(id);
      if (!ref.mounted) return null;
      final latest = state.requireValue;
      _emit(
        latest.copyWith(
          pendingUnreadIds: {...latest.pendingUnreadIds}..remove(id),
        ),
      );
      return null;
    } on AppFailure catch (failure) {
      if (!ref.mounted) return failure;
      final latest = state.requireValue;
      _emit(
        latest.copyWith(
          notices: _withRead(latest.notices, {id}, isRead: true),
          pendingUnreadIds: {...latest.pendingUnreadIds}..remove(id),
        ),
      );
      return failure;
    }
  }

  /// Optimistically marks every unread notice read, restoring exactly those
  /// notices if the save fails. Also used by the snackbar's Retry.
  Future<AppFailure?> markAllAsRead() async {
    final current = state.value;
    if (current == null || !current.canMarkAllAsRead) return null;
    final unreadIds = {
      for (final notice in current.notices)
        if (!notice.isRead) notice.id,
    };

    _emit(
      current.copyWith(
        notices: _withRead(current.notices, unreadIds, isRead: true),
        pendingIds: {...current.pendingIds, ...unreadIds},
        markAllInFlight: true,
      ),
    );

    try {
      await _repository.markAllAsRead();
      if (!ref.mounted) return null;
      final latest = state.requireValue;
      _emit(
        latest.copyWith(
          pendingIds: latest.pendingIds.difference(unreadIds),
          markAllInFlight: false,
        ),
      );
      return null;
    } on AppFailure catch (failure) {
      if (!ref.mounted) return failure;
      final latest = state.requireValue;
      _emit(
        latest.copyWith(
          notices: _withRead(latest.notices, unreadIds, isRead: false),
          pendingIds: latest.pendingIds.difference(unreadIds),
          markAllInFlight: false,
        ),
      );
      return failure;
    }
  }

  void _emit(NoticeBoardState next) => state = AsyncData(next);

  static Notice? _find(NoticeBoardState state, String id) {
    for (final notice in state.notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  static List<Notice> _withRead(
    List<Notice> notices,
    Set<String> ids, {
    required bool isRead,
  }) {
    return [
      for (final notice in notices)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ];
  }

  static List<Notice> _newestFirst(List<Notice> notices) {
    return [...notices]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
  }
}
