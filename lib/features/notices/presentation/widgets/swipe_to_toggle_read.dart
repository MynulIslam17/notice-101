import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

/// Swipe a notice either way to mark it read or unread (bonus O-02). The card
/// never leaves the list through the swipe itself: the board state decides
/// what is shown. Screen-reader users get the same action as a custom
/// semantics action, because a swipe is not accessible.
class SwipeToToggleRead extends StatelessWidget {
  const SwipeToToggleRead({
    super.key,
    required this.notice,
    required this.onToggle,
    required this.child,
  });

  final Notice notice;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final actionKey = notice.isRead ? 'swipe.mark_unread' : 'swipe.mark_read';
    final action = context.tr(actionKey);
    return Semantics(
      customSemanticsActions: {CustomSemanticsAction(label: action): onToggle},
      child: Dismissible(
        key: ValueKey('swipe-${notice.id}'),
        confirmDismiss: (_) async {
          onToggle();
          return false; // The card slides back; state drives the list.
        },
        background: _SwipeBackground(
          label: action,
          isRead: notice.isRead,
          alignment: AlignmentDirectional.centerStart,
        ),
        secondaryBackground: _SwipeBackground(
          label: action,
          isRead: notice.isRead,
          alignment: AlignmentDirectional.centerEnd,
        ),
        child: child,
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.label,
    required this.isRead,
    required this.alignment,
  });

  final String label;
  final bool isRead;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final scheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Container(
        alignment: alignment,
        padding: EdgeInsets.symmetric(horizontal: spacing.xl),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(spacing.radius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isRead
                  ? Icons.mark_email_unread_rounded
                  : Icons.mark_email_read_rounded,
              color: scheme.onPrimaryContainer,
            ),
            SizedBox(width: spacing.sm),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: scheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
