import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_state.dart';
import '../widgets/board_menu.dart';
import '../widgets/mark_all_read_button.dart';
import 'board_body.dart';

/// Compact: the wireframe layout. Medium: the same structure in a centred
/// column with wider gutters (D-21).
class SingleColumnLayout extends StatelessWidget {
  const SingleColumnLayout({
    super.key,
    required this.board,
    required this.content,
    required this.isMedium,
  });

  final AsyncValue<NoticeBoardState> board;
  final NoticeBoardState? content;
  final bool isMedium;

  @override
  Widget build(BuildContext context) {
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
        child: BoardBody(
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
