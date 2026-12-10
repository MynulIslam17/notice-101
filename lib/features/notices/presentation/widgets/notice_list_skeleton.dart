import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';

/// Skeleton placeholders shown while notices load (brief p.2, wireframe 4).
/// Pulses gently unless the system asks for reduced motion.
class NoticeListSkeleton extends StatefulWidget {
  const NoticeListSkeleton({super.key, this.rows = 5, this.padding});

  final int rows;

  /// Defaults to the notice list's padding, so cards line up.
  final EdgeInsetsGeometry? padding;

  @override
  State<NoticeListSkeleton> createState() => _NoticeListSkeletonState();
}

class _NoticeListSkeletonState extends State<NoticeListSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: AppMotion.skeletonPulse,
    lowerBound: 0.45,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse
        ..stop()
        ..value = 1;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final sizes = context.sizes;
    final colors = context.appColors;
    final color = colors.skeleton;
    final line = BorderRadius.circular(sizes.skeletonLine / 2);

    Widget bar(double widthFactor) => FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        height: sizes.skeletonLine,
        decoration: BoxDecoration(color: color, borderRadius: line),
      ),
    );

    // Same shell as NoticeCard (surface, outline, radius, padding, round
    // category icon), so the list does not jump when notices arrive.
    Widget card() => DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(spacing.radius),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing.lg),
        child: Row(
          children: [
            Container(
              width: sizes.categoryIcon,
              height: sizes.categoryIcon,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bar(0.7),
                  SizedBox(height: spacing.sm),
                  bar(0.4),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return Semantics(
      label: context.tr('states.loading'),
      liveRegion: true,
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: _pulse,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding:
                widget.padding ??
                EdgeInsets.fromLTRB(
                  spacing.lg,
                  spacing.sm,
                  spacing.lg,
                  spacing.xl,
                ),
            itemCount: widget.rows,
            separatorBuilder: (_, _) => SizedBox(height: spacing.md),
            itemBuilder: (_, _) => card(),
          ),
        ),
      ),
    );
  }
}
