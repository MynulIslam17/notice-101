import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import 'controllers/notice_board_controller.dart';
import 'widgets/board_menu.dart';
import 'widgets/board_message_view.dart';
import 'widgets/mark_all_read_button.dart';
import 'widgets/notice_feed.dart';
import 'widgets/notice_filter_bar.dart';
import 'widgets/notice_list_skeleton.dart';

/// The single notice board screen (brief p.1, wireframes 1–6).
///
/// It only arranges shared widgets around [noticeBoardControllerProvider];
/// the tablet layout (D-21) will arrange the same widgets differently.
class NoticeBoardScreen extends ConsumerWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(noticeBoardControllerProvider);
    final controller = ref.read(noticeBoardControllerProvider.notifier);
    final spacing = context.spacing;
    // A full load (first start, error Retry, debug reload) shows the skeleton
    // or the error state even when Riverpod still holds an older list.
    // Pull to refresh and saves never put the board into loading or error.
    final content = board.isLoading || board.hasError ? null : board.value;
    // Header actions only make sense once notices are on screen
    // (wireframes 4–6 show the title alone).
    final hasNotices = content?.notices.isNotEmpty ?? false;

    final Widget body;
    if (board.isLoading) {
      body = const NoticeListSkeleton(key: ValueKey('loading'));
    } else if (content case final state?) {
      body = Column(
        key: const ValueKey('content'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.notices.isNotEmpty)
            Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.lg,
                spacing.xs,
                spacing.lg,
                spacing.sm,
              ),
              child: NoticeFilterBar(
                filter: state.filter,
                unreadCount: state.unreadCount,
                onChanged: controller.setFilter,
              ),
            ),
          Expanded(child: NoticeFeed(board: state)),
        ],
      );
    } else {
      body = BoardMessageView.error(
        key: const ValueKey('error'),
        onRetry: controller.retryLoad,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        actions: [
          if (hasNotices) const MarkAllReadButton(),
          const BoardMenu(),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: AnimatedSwitcher(duration: AppMotion.medium, child: body),
      ),
    );
  }
}
