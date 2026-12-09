import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_board_state.freezed.dart';

/// The All / Unread filter chips (brief p.3 Must have).
enum NoticeFilter { all, unread }

/// Everything the notice board shows, shared by mobile and tablet layouts
/// (D-22).
@freezed
abstract class NoticeBoardState with _$NoticeBoardState {
  const NoticeBoardState._();

  const factory NoticeBoardState({
    /// Newest first (A-14). Read flags include optimistic changes.
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,

    /// Cards currently opened in place.
    @Default(<String>{}) Set<String> expandedIds,

    /// Notices whose optimistic "read" is not confirmed yet. Guards against
    /// double taps and is re-applied over refreshed data.
    @Default(<String>{}) Set<String> pendingIds,

    /// A "Mark all read" request is in flight.
    @Default(false) bool markAllInFlight,

    /// Notices opened under the Unread filter stay visible until the filter
    /// changes or the list refreshes, so they never vanish while being read
    /// (D-13).
    @Default(<String>{}) Set<String> keepVisibleIds,
  }) = _NoticeBoardState;

  /// The unread count badge.
  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  /// The notices the current filter shows.
  List<Notice> get visibleNotices => switch (filter) {
    NoticeFilter.all => notices,
    NoticeFilter.unread =>
      notices
          .where(
            (notice) => !notice.isRead || keepVisibleIds.contains(notice.id),
          )
          .toList(),
  };

  /// "Mark all read" is available when something is unread and no other save
  /// is in flight (D-30).
  bool get canMarkAllAsRead =>
      unreadCount > 0 && !markAllInFlight && pendingIds.isEmpty;
}
