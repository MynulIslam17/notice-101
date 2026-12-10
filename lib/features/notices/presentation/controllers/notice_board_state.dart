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

    /// Category filter chip (bonus O-01); null shows every category. Combines
    /// with [filter].
    NoticeCategory? category,

    /// Cards currently opened in place.
    @Default(<String>{}) Set<String> expandedIds,

    /// Notices whose optimistic "read" is not confirmed yet. Guards against
    /// double taps and is re-applied over refreshed data.
    @Default(<String>{}) Set<String> pendingIds,

    /// Notices whose optimistic "unread" (swipe, O-02) is not confirmed yet.
    /// Re-applied over refreshed data like [pendingIds].
    @Default(<String>{}) Set<String> pendingUnreadIds,

    /// A "Mark all read" request is in flight.
    @Default(false) bool markAllInFlight,

    /// Notices opened under the Unread filter stay visible until the filter
    /// changes or the list refreshes, so they never vanish while being read
    /// (D-13).
    @Default(<String>{}) Set<String> keepVisibleIds,
  }) = _NoticeBoardState;

  /// The unread count badge.
  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  /// The notices the current filters show.
  List<Notice> get visibleNotices => [
    for (final notice in notices)
      if ((category == null || notice.category == category) &&
          (filter == NoticeFilter.all ||
              !notice.isRead ||
              keepVisibleIds.contains(notice.id)))
        notice,
  ];

  /// A read or unread save for [id] is in flight (double-tap guard).
  bool isSaving(String id) =>
      pendingIds.contains(id) || pendingUnreadIds.contains(id);

  /// "Mark all read" is available when something is unread and no other save
  /// is in flight (D-30).
  bool get canMarkAllAsRead =>
      unreadCount > 0 &&
      !markAllInFlight &&
      pendingIds.isEmpty &&
      pendingUnreadIds.isEmpty;
}
