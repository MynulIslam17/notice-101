import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';

/// Centred illustration, title, message and optional action: the empty,
/// error and "You're all caught up" views (brief p.2, wireframes 5 and 6).
class BoardMessageView extends StatelessWidget {
  const BoardMessageView({
    super.key,
    required this.icon,
    required this.titleKey,
    required this.messageKey,
    this.isError = false,
    this.onRetry,
  });

  /// Wireframe 5: "No notices yet".
  const BoardMessageView.empty({super.key})
    : icon = Icons.campaign_rounded,
      titleKey = 'states.empty_title',
      messageKey = 'states.empty_message',
      isError = false,
      onRetry = null;

  /// Brief p.2: the Unread filter's friendly empty view.
  const BoardMessageView.caughtUp({super.key})
    : icon = Icons.task_alt_rounded,
      titleKey = 'states.caught_up_title',
      messageKey = 'states.caught_up_message',
      isError = false,
      onRetry = null;

  /// A category chip (O-01) with no notices in it.
  const BoardMessageView.categoryEmpty({super.key})
    : icon = Icons.filter_alt_off_rounded,
      titleKey = 'states.category_empty_title',
      messageKey = 'states.category_empty_message',
      isError = false,
      onRetry = null;

  /// Wireframe 6: a friendly message with Retry, never the raw error.
  const BoardMessageView.error({super.key, required VoidCallback this.onRetry})
    : icon = Icons.warning_amber_rounded,
      titleKey = 'states.error_title',
      messageKey = 'states.error_message',
      isError = true;

  final IconData icon;
  final String titleKey;
  final String messageKey;
  final bool isError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.appColors;
    final sizes = context.sizes;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: sizes.stateTextMaxWidth),
        child: Padding(
          padding: EdgeInsets.all(spacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ExcludeSemantics(
                child: Container(
                  width: sizes.stateIllustration,
                  height: sizes.stateIllustration,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isError
                        ? colors.errorIconBackground
                        : colors.categoryIconBackground,
                  ),
                  child: Icon(
                    icon,
                    size: sizes.stateGlyph,
                    color: isError ? colors.errorIcon : colors.categoryIcon,
                  ),
                ),
              ),
              SizedBox(height: spacing.lg),
              Semantics(
                header: true,
                liveRegion: isError,
                child: Text(
                  context.tr(titleKey),
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
              ),
              SizedBox(height: spacing.sm),
              Text(
                context.tr(messageKey),
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (onRetry != null) ...[
                SizedBox(height: spacing.lg),
                FilledButton(
                  onPressed: onRetry,
                  child: Text(context.tr('actions.retry')),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
