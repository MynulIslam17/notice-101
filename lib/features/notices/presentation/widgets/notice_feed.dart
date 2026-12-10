import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_board_state.dart';
import 'board_message_view.dart';
import 'notice_card.dart';
import 'retry_snack_bar.dart';

/// The pull-to-refresh notice list, with the empty and "You're all caught
/// up" views inside it so they can be refreshed too (brief p.2, p.3).
/// Layout-independent: the mobile and tablet layouts both use it.
class NoticeFeed extends ConsumerStatefulWidget {
  const NoticeFeed({super.key, required this.board, this.gutter});

  final NoticeBoardState board;

  /// Horizontal padding; defaults to the mobile gutter (`spacing.lg`).
  final double? gutter;

  @override
  ConsumerState<NoticeFeed> createState() => _NoticeFeedState();
}

class _NoticeFeedState extends ConsumerState<NoticeFeed> {
  final _refreshKey = GlobalKey<RefreshIndicatorState>();

  NoticeBoardController get _controller =>
      ref.read(noticeBoardControllerProvider.notifier);

  Future<void> _refresh() async {
    final failure = await _controller.refresh();
    if (failure == null || !mounted) return;
    showRetrySnackBar(
      context,
      messageKey: 'feedback.refresh_failed',
      // Retry through the indicator so the reload is visible again.
      onRetry: () => _refreshKey.currentState?.show(),
    );
  }

  void _toggle(String id) {
    runSaveWithRetry(
      context,
      save: () => _controller.toggleExpanded(id),
      retry: () => _controller.markAsRead(id),
      failureMessageKey: 'feedback.mark_read_failed',
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final board = widget.board;
    final visible = board.visibleNotices;
    final gutter = widget.gutter ?? spacing.lg;

    return RefreshIndicator(
      key: _refreshKey,
      onRefresh: _refresh,
      child: CustomScrollView(
        // Keeps the scroll offset when the layout switches (D-22).
        key: const PageStorageKey('notice-feed'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (visible.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: board.notices.isEmpty
                  ? const BoardMessageView.empty()
                  : const BoardMessageView.caughtUp(),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                gutter,
                spacing.sm,
                gutter,
                spacing.xl,
              ),
              sliver: SliverList.separated(
                itemCount: visible.length,
                separatorBuilder: (_, _) => SizedBox(height: spacing.md),
                itemBuilder: (context, index) {
                  final notice = visible[index];
                  return NoticeCard(
                    key: ValueKey(notice.id),
                    notice: notice,
                    isExpanded: board.expandedIds.contains(notice.id),
                    onTap: () => _toggle(notice.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
