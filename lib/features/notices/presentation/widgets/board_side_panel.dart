import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_board_state.dart';
import 'board_menu.dart';
import 'mark_all_read_button.dart';
import 'notice_filter_bar.dart';

/// The expanded layout's side panel (D-21): heading and menu, the unread
/// summary, the All/Unread chips and Mark all read. Scrolls at short heights
/// (phone landscape). Like the mobile header, it shows only the heading and
/// menu until notices are loaded (D-36).
class BoardSidePanel extends ConsumerWidget {
  const BoardSidePanel({super.key, required this.content});

  final NoticeBoardState? content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final state = content;
    final hasNotices = state != null && state.notices.isNotEmpty;
    final controller = ref.read(noticeBoardControllerProvider.notifier);

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    context.tr('notices.title'),
                    style: theme.appBarTheme.titleTextStyle,
                  ),
                ),
              ),
              const BoardMenu(),
            ],
          ),
          if (hasNotices) ...[
            SizedBox(height: spacing.xl),
            _UnreadSummary(count: state.unreadCount),
            SizedBox(height: spacing.xl),
            NoticeFilterBar(
              filter: state.filter,
              unreadCount: state.unreadCount,
              onChanged: controller.setFilter,
              category: state.category,
              onCategoryChanged: controller.setCategory,
            ),
            SizedBox(height: spacing.md),
            const MarkAllReadButton(withIcon: true),
          ],
        ],
      ),
    );
  }
}

/// Large unread count with a label, or "Nothing unread".
class _UnreadSummary extends StatelessWidget {
  const _UnreadSummary({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(spacing.lg),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(spacing.radius),
        ),
        child: count == 0
            ? Text(
                context.tr('panel.all_read'),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MaterialLocalizations.of(context).formatDecimal(count),
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    context.tr('panel.unread_summary'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
