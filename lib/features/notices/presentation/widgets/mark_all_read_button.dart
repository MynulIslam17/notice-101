import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/notice_board_controller.dart';
import 'retry_snack_bar.dart';

/// "Mark all read" (brief p.3, wireframe header). Disabled while nothing is
/// unread or a save is in flight, so repeated taps send one request (D-30).
class MarkAllReadButton extends ConsumerWidget {
  const MarkAllReadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canMarkAll = ref.watch(
      noticeBoardControllerProvider.select(
        (board) => board.value?.canMarkAllAsRead ?? false,
      ),
    );
    final controller = ref.read(noticeBoardControllerProvider.notifier);
    return TextButton(
      onPressed: canMarkAll
          ? () => runSaveWithRetry(
              context,
              save: controller.markAllAsRead,
              failureMessageKey: 'feedback.mark_all_failed',
            )
          : null,
      child: Text(context.tr('notices.mark_all_read')),
    );
  }
}
