import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization.dart';
import '../../../../app/settings/theme_mode_controller.dart';
import '../../../../app/theme/app_theme.dart';
import '../../domain/notice_debug_controls.dart';
import '../controllers/notice_board_controller.dart';

/// Overflow menu in the board header (D-12): language, theme and the debug
/// switches that make the next load or save fail once (brief p.3).
class BoardMenu extends ConsumerWidget {
  const BoardMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final debug = ref.watch(noticeDebugControlsProvider);
    final locale = context.locale;

    return PopupMenuButton<VoidCallback>(
      tooltip: context.tr('menu.tooltip'),
      icon: const Icon(Icons.more_vert),
      onSelected: (action) => action(),
      // The builder's own context belongs to the popup route, which is gone
      // by the time onSelected runs, so actions use the screen's [context].
      // The debug flags are read here, so the checks are current when the
      // menu opens.
      itemBuilder: (_) => [
        _MenuSectionHeader(context.tr('menu.language')),
        for (final option in AppLocalization.supportedLocales)
          CheckedPopupMenuItem(
            checked: locale == option,
            value: () => context.setLocale(option),
            child: Text(context.tr('language.${option.languageCode}')),
          ),
        const PopupMenuDivider(),
        _MenuSectionHeader(context.tr('menu.theme')),
        for (final mode in ThemeMode.values)
          CheckedPopupMenuItem(
            checked: themeMode == mode,
            value: () =>
                ref.read(themeModeControllerProvider.notifier).select(mode),
            child: Text(context.tr('theme.${mode.name}')),
          ),
        const PopupMenuDivider(),
        _MenuSectionHeader(context.tr('menu.debug')),
        CheckedPopupMenuItem(
          checked: debug.failNextLoad,
          value: () => debug.failNextLoad = !debug.failNextLoad,
          child: Text(context.tr('debug.fail_next_load')),
        ),
        CheckedPopupMenuItem(
          checked: debug.failNextSave,
          value: () => debug.failNextSave = !debug.failNextSave,
          child: Text(context.tr('debug.fail_next_save')),
        ),
        CheckedPopupMenuItem(
          checked: debug.returnEmptyList,
          value: () => debug.returnEmptyList = !debug.returnEmptyList,
          child: Text(context.tr('debug.return_empty')),
        ),
        PopupMenuItem(
          // A full reload shows the skeleton, then the result (list, empty or
          // error state), which is how the debug switches are demonstrated.
          value: () =>
              ref.read(noticeBoardControllerProvider.notifier).retryLoad(),
          // Same structure as CheckedPopupMenuItem, so the labels align.
          child: ListTileTheme.merge(
            contentPadding: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.refresh_rounded),
              title: Text(context.tr('debug.reload')),
            ),
          ),
        ),
      ],
    );
  }
}

/// A non-interactive section label. K-07: a disabled menu item rendered the
/// labels faded; this keeps them at full AA contrast and marks them as
/// headers for screen readers.
class _MenuSectionHeader extends PopupMenuEntry<VoidCallback> {
  const _MenuSectionHeader(this.label);

  final String label;

  @override
  double get height => kMinInteractiveDimension * 0.75;

  @override
  bool represents(VoidCallback? value) => false;

  @override
  State<_MenuSectionHeader> createState() => _MenuSectionHeaderState();
}

class _MenuSectionHeaderState extends State<_MenuSectionHeader> {
  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Container(
        constraints: BoxConstraints(minHeight: widget.height),
        alignment: AlignmentDirectional.centerStart,
        padding: EdgeInsetsDirectional.fromSTEB(
          spacing.lg,
          spacing.sm,
          spacing.lg,
          spacing.xs,
        ),
        child: Text(
          widget.label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
