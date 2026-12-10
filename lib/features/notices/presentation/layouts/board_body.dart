import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_board_state.dart';
import '../widgets/board_message_view.dart';
import '../widgets/notice_feed.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_list_skeleton.dart';

/// The loading, error and list area shared by all layouts.
class BoardBody extends ConsumerWidget {
  const BoardBody({
    super.key,
    required this.board,
    required this.content,
    required this.gutter,
    required this.showFilters,
  });

  final AsyncValue<NoticeBoardState> board;
  final NoticeBoardState? content;
  final double gutter;

  /// False in the expanded layout, where the filters live in the side panel.
  final bool showFilters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;

    final Widget body;
    if (board.isLoading) {
      body = NoticeListSkeleton(
        key: const ValueKey('loading'),
        padding: EdgeInsets.fromLTRB(gutter, spacing.sm, gutter, spacing.xl),
      );
    } else if (content case final state?) {
      body = Column(
        key: const ValueKey('content'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showFilters && state.notices.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(
                gutter,
                spacing.xs,
                gutter,
                spacing.sm,
              ),
              child: BoardFilterBar(state: state),
            ),
          Expanded(
            child: NoticeFeed(board: state, gutter: gutter),
          ),
        ],
      );
    } else {
      body = BoardMessageView.error(
        key: const ValueKey('error'),
        onRetry: ref.read(noticeBoardControllerProvider.notifier).retryLoad,
      );
    }
    return AnimatedSwitcher(duration: AppMotion.medium, child: body);
  }
}
