import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_controller.dart';
import '../layouts/side_panel_layout.dart';
import '../layouts/single_column_layout.dart';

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
      WindowSizeClass.compact => SingleColumnLayout(
        board: board,
        content: content,
        isMedium: false,
      ),
      WindowSizeClass.medium => SingleColumnLayout(
        board: board,
        content: content,
        isMedium: true,
      ),
      WindowSizeClass.expanded => SidePanelLayout(
        board: board,
        content: content,
      ),
    };
  }
}
