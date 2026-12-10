import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_link.dart';
import '../formatters/notice_time_format.dart';
import 'attachment_chip.dart';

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
    final link = notice.link;
    final body = bodyWithoutLinks(isBangla ? notice.bodyBn : notice.bodyEn);
    final meta =
        '${formatNoticeTime(context, notice.publishedAt)} · '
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
                    CategoryIcon(category: notice.category, muted: isFaded),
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
                          Row(
                            children: [
                              Flexible(
                                child: Text(meta, style: textTheme.bodySmall),
                              ),
                              // Scannable hint that the notice has an
                              // attachment (O-03).
                              if (link != null) ...[
                                SizedBox(width: spacing.xs),
                                Semantics(
                                  label: context.tr('notice.has_attachment'),
                                  child: Icon(
                                    Icons.attach_file_rounded,
                                    size: sizes.metaGlyph,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ],
                          ),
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
                    SizedBox(width: spacing.xs),
                    // Subtle open/close cue; the expanded state is already
                    // announced through Semantics.
                    ExcludeSemantics(
                      child: AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: AppMotion.medium,
                        curve: AppMotion.curve,
                        child: Icon(
                          Icons.expand_more_rounded,
                          size: sizes.categoryGlyph,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                body,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurface,
                                ),
                              ),
                              if (link != null) ...[
                                SizedBox(height: spacing.md),
                                AttachmentChip(link: link),
                              ],
                            ],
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
}

/// The round category icon at the start of a card (wireframe 1).
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({super.key, required this.category, this.muted = false});

  final NoticeCategory category;

  /// Read and closed notices "fade back" (D-40): a neutral icon instead of
  /// the brand tint, still ≥ 3:1 against its circle in both themes.
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final scheme = Theme.of(context).colorScheme;
    final sizes = context.sizes;
    final glyph = muted ? scheme.onSurfaceVariant : colors.categoryIcon;
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.curve,
        width: sizes.categoryIcon,
        height: sizes.categoryIcon,
        decoration: BoxDecoration(
          color: muted ? scheme.outlineVariant : colors.categoryIconBackground,
          shape: BoxShape.circle,
        ),
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: glyph),
          duration: AppMotion.medium,
          curve: AppMotion.curve,
          builder: (context, color, _) => Icon(
            switch (category) {
              NoticeCategory.classes => Icons.videocam_rounded,
              NoticeCategory.exams => Icons.edit_note_rounded,
              NoticeCategory.general => Icons.campaign_rounded,
            },
            size: sizes.categoryGlyph,
            color: color,
          ),
        ),
      ),
    );
  }
}
