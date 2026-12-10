import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/notice_board_controller.dart';
import 'feedback_snack_bars.dart';

/// "Mark all read" (brief p.3, wireframe header). Disabled while nothing is
/// unread or a save is in flight, so repeated taps send one request (D-30).
class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key, this.withIcon = false});

  /// Adds a leading icon (side panel of the expanded layout).
  final bool withIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canMarkAll = ref.watch(
      noticeBoardControllerProvider.select(
        (board) => board.value?.canMarkAllAsRead ?? false,
      ),
    );
    final controller = ref.read(noticeBoardControllerProvider.notifier);
    final VoidCallback? onPressed = canMarkAll
        ? () => runSaveWithRetry(
            context,
            save: controller.markAllAsRead,
            failureMessageKey: 'feedback.mark_all_failed',
          )
        : null;
    final label = Text(context.tr('notices.mark_all_read'));
    return withIcon
        ? TextButton.icon(
            onPressed: onPressed,
            icon: const Icon(Icons.done_all_rounded),
            label: label,
          )
        : TextButton(onPressed: onPressed, child: label);
  }
}
