import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_state.dart';
import '../widgets/board_side_panel.dart';
import 'board_body.dart';

/// Expanded: a side panel (heading, unread summary, filters, Mark all read,
/// menu) next to the notice list at a readable width. Notices still open in
/// place; there is no detail pane (D-19, D-21).
class SidePanelLayout extends StatelessWidget {
  const SidePanelLayout({
    super.key,
    required this.board,
    required this.content,
  });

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
                    child: BoardBody(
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
