import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import 'controllers/notice_board_controller.dart';
import 'controllers/notice_board_state.dart';
import 'widgets/board_menu.dart';
import 'widgets/board_message_view.dart';
import 'widgets/board_side_panel.dart';
import 'widgets/mark_all_read_button.dart';
import 'widgets/notice_feed.dart';
import 'widgets/notice_filter_bar.dart';
import 'widgets/notice_list_skeleton.dart';

/// The single notice board screen (brief p.1, wireframes 1–6).
///
/// Picks a layout from the window width (D-20, D-21). Every layout composes
/// the same shared widgets around [noticeBoardControllerProvider], so the
/// filter, opened notices and pending saves survive rotation and resizing
/// (D-22). There is no other screen or route.
class NoticeBoardScreen extends ConsumerWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(noticeBoardControllerProvider);
    // A full load (first start, error Retry, debug reload) shows the skeleton
    // or the error state even when Riverpod still holds an older list.
    // Pull to refresh and saves never put the board into loading or error.
    final content = board.isLoading || board.hasError ? null : board.value;

    return switch (WindowSizeClass.of(context)) {
      WindowSizeClass.compact => _SingleColumnLayout(
        board: board,
        content: content,
        isMedium: false,
      ),
      WindowSizeClass.medium => _SingleColumnLayout(
        board: board,
        content: content,
        isMedium: true,
      ),
      WindowSizeClass.expanded => _SidePanelLayout(
        board: board,
        content: content,
      ),
    };
  }
}

/// Compact: the wireframe layout. Medium: the same structure in a centred
/// column with wider gutters.
class _SingleColumnLayout extends ConsumerWidget {
  const _SingleColumnLayout({
    required this.board,
    required this.content,
    required this.isMedium,
  });

  final AsyncValue<NoticeBoardState> board;
  final NoticeBoardState? content;
  final bool isMedium;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final gutter = isMedium ? spacing.xl : spacing.lg;
    // Header actions only make sense once notices are on screen
    // (wireframes 4–6 show the title alone, D-36).
    final hasNotices = content?.notices.isNotEmpty ?? false;

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        titleSpacing: gutter,
        actions: [
          if (hasNotices) const MarkAllReadButton(),
          const BoardMenu(),
          SizedBox(width: isMedium ? spacing.md : spacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: _BoardMain(
          board: board,
          content: content,
          gutter: gutter,
          showFilters: true,
        ),
      ),
    );
    if (!isMedium) return scaffold;
    // Medium: the whole screen, header included, in one centred column so
    // the title, chips and cards share the same left edge.
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: context.sizes.mediumContentMaxWidth,
          ),
          child: scaffold,
        ),
      ),
    );
  }
}

/// Expanded: a side panel (heading, unread summary, filters, Mark all read,
/// menu) next to the notice list at a readable width. Notices still open in
/// place; there is no detail pane (D-19, D-21).
class _SidePanelLayout extends StatelessWidget {
  const _SidePanelLayout({required this.board, required this.content});

  final AsyncValue<NoticeBoardState> board;
  final NoticeBoardState? content;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final sizes = context.sizes;
    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: sizes.sidePanelWidth,
              child: BoardSidePanel(content: content),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: sizes.listMaxWidth),
                  child: Padding(
                    padding: EdgeInsets.only(top: spacing.lg),
                    child: _BoardMain(
                      board: board,
                      content: content,
                      gutter: spacing.xl,
                      showFilters: false,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The loading, error and list area shared by all layouts.
class _BoardMain extends ConsumerWidget {
  const _BoardMain({
    required this.board,
    required this.content,
    required this.gutter,
    required this.showFilters,
  });

  final AsyncValue<NoticeBoardState> board;
  final NoticeBoardState? content;
  final double gutter;
  final bool showFilters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final controller = ref.read(noticeBoardControllerProvider.notifier);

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
              child: NoticeFilterBar(
                filter: state.filter,
                unreadCount: state.unreadCount,
                onChanged: controller.setFilter,
                category: state.category,
                onCategoryChanged: controller.setCategory,
              ),
            ),
          Expanded(
            child: NoticeFeed(board: state, gutter: gutter),
          ),
        ],
      );
    } else {
      body = BoardMessageView.error(
        key: const ValueKey('error'),
        onRetry: controller.retryLoad,
      );
    }
    return AnimatedSwitcher(duration: AppMotion.medium, child: body);
  }
}
