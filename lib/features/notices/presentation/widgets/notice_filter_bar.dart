import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_board_state.dart';

/// The All / Unread chips with the unread count badge on the Unread chip
/// (brief p.3; badge placement D-11), followed by the category chips in the
/// same row (bonus O-01, wireframe 1: "All · Unread · Exams · Classes").
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.filter,
    required this.unreadCount,
    required this.onChanged,
    this.category,
    this.onCategoryChanged,
  });

  final NoticeFilter filter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onChanged;

  /// The selected category chip, if any (O-01).
  final NoticeCategory? category;

  /// Called with the tapped category; tapping the selected one clears it.
  /// Without it, no category chips are shown.
  final ValueChanged<NoticeCategory>? onCategoryChanged;

  /// Wireframe order, then the remaining category.
  static const categoryOrder = [
    NoticeCategory.exams,
    NoticeCategory.classes,
    NoticeCategory.general,
  ];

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
        if (onCategoryChanged case final onCategory?)
          for (final item in categoryOrder)
            ChoiceChip(
              label: Text(context.tr('category.${item.name}')),
              selected: category == item,
              tooltip: context.tr('filter.category_tooltip'),
              onSelected: (_) => onCategory(item),
            ),
      ],
    );
  }
}

/// The filter bar connected to the board: the same chips in the mobile
/// header and the tablet side panel.
class BoardFilterBar extends ConsumerWidget {
  const BoardFilterBar({super.key, required this.state});

  final NoticeBoardState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(noticeBoardControllerProvider.notifier);
    return NoticeFilterBar(
      filter: state.filter,
      unreadCount: state.unreadCount,
      onChanged: controller.setFilter,
      category: state.category,
      onCategoryChanged: controller.setCategory,
    );
  }
}

/// Unread count bubble. Digits follow the locale (Bangla digits in Bangla),
/// on screen and in the screen-reader label.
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
    final digits = MaterialLocalizations.of(context).formatDecimal(count);
    return Semantics(
      label: context.tr('filter.unread_count', args: [digits]),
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
          digits,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: foreground, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
