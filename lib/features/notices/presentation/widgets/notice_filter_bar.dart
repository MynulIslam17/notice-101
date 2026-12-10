import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../controllers/notice_board_state.dart';

/// The All / Unread chips with the unread count badge on the Unread chip
/// (brief p.3; badge placement D-11).
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.filter,
    required this.unreadCount,
    required this.onChanged,
  });

  final NoticeFilter filter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: [
        ChoiceChip(
          label: Text(context.tr('filter.all')),
          selected: filter == NoticeFilter.all,
          onSelected: (_) => onChanged(NoticeFilter.all),
        ),
        ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.tr('filter.unread')),
              if (unreadCount > 0) ...[
                SizedBox(width: spacing.sm),
                UnreadCountBadge(
                  count: unreadCount,
                  inverted: filter == NoticeFilter.unread,
                ),
              ],
            ],
          ),
          selected: filter == NoticeFilter.unread,
          onSelected: (_) => onChanged(NoticeFilter.unread),
        ),
      ],
    );
  }
}

/// Unread count bubble. Digits follow the locale (Bangla digits in Bangla).
class UnreadCountBadge extends StatelessWidget {
  const UnreadCountBadge({
    super.key,
    required this.count,
    this.inverted = false,
  });

  final int count;

  /// True on a selected (filled) chip, where the colours swap.
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    final background = inverted ? scheme.onPrimary : scheme.primary;
    final foreground = inverted ? scheme.primary : scheme.onPrimary;
    return Semantics(
      label: context.tr('filter.unread_count', args: ['$count']),
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: AppMotion.short,
        constraints: BoxConstraints(minWidth: context.sizes.badgeMinWidth),
        padding: EdgeInsets.symmetric(horizontal: spacing.xs),
        decoration: ShapeDecoration(
          color: background,
          shape: const StadiumBorder(),
        ),
        child: Text(
          MaterialLocalizations.of(context).formatDecimal(count),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: foreground, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
