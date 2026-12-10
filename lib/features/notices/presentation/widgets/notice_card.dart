import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

/// One notice. Tapping it expands it in place to show the full text; there is
/// no detail screen (brief p.2, p.3).
///
/// Unread notices are distinguishable without colour (brief p.2): a "New"
/// label and a bold title. Read notices fade back (p.1) only while closed, so
/// an open notice always reads at full contrast (wireframe 2).
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.appColors;
    final sizes = context.sizes;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isBangla = context.locale.languageCode == 'bn';
    final isUnread = !notice.isRead;
    final isFaded = notice.isRead && !isExpanded;

    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final meta =
        '${_formatTime(context, notice.publishedAt)} · '
        '${context.tr('category.${notice.category.name}')}';

    return Semantics(
      button: true,
      expanded: isExpanded,
      hint: context.tr(isExpanded ? 'notice.close_hint' : 'notice.open_hint'),
      child: Material(
        color: colors.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radius),
          side: BorderSide(
            color: isUnread ? colors.unreadCardBorder : colors.cardBorder,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(spacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    AnimatedOpacity(
                      opacity: isFaded ? colors.readIconOpacity : 1,
                      duration: AppMotion.medium,
                      child: CategoryIcon(category: notice.category),
                    ),
                    SizedBox(width: spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedDefaultTextStyle(
                            duration: AppMotion.medium,
                            curve: AppMotion.curve,
                            style: textTheme.titleMedium!.copyWith(
                              fontWeight: isUnread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isFaded
                                  ? scheme.onSurfaceVariant
                                  : scheme.onSurface,
                            ),
                            child: Text(title),
                          ),
                          SizedBox(height: spacing.xs),
                          Text(meta, style: textTheme.bodySmall),
                        ],
                      ),
                    ),
                    if (isUnread) ...[
                      SizedBox(width: spacing.sm),
                      Text(
                        context.tr('notice.new'),
                        style: textTheme.labelLarge?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                AnimatedSize(
                  duration: AppMotion.medium,
                  curve: AppMotion.curve,
                  alignment: AlignmentDirectional.topStart,
                  child: isExpanded
                      ? Padding(
                          padding: EdgeInsetsDirectional.only(
                            top: spacing.md,
                            start: sizes.categoryIcon + spacing.md,
                          ),
                          child: Text(
                            body,
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// `published_at` is a time of day only, shown as a localized clock time
  /// (D-10), e.g. "9:45 AM" or Bangla digits in Bangla.
  static String _formatTime(BuildContext context, Duration timeOfDay) {
    return MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(
        hour: timeOfDay.inHours,
        minute: timeOfDay.inMinutes.remainder(60),
      ),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
  }
}

/// The round category icon at the start of a card (wireframe 1).
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({super.key, required this.category});

  final NoticeCategory category;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final sizes = context.sizes;
    return ExcludeSemantics(
      child: Container(
        width: sizes.categoryIcon,
        height: sizes.categoryIcon,
        decoration: BoxDecoration(
          color: colors.categoryIconBackground,
          shape: BoxShape.circle,
        ),
        child: Icon(
          switch (category) {
            NoticeCategory.classes => Icons.videocam_rounded,
            NoticeCategory.exams => Icons.edit_note_rounded,
            NoticeCategory.general => Icons.campaign_rounded,
          },
          size: sizes.categoryGlyph,
          color: colors.categoryIcon,
        ),
      ),
    );
  }
}
