import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localization.dart';
import '../../../../app/settings/theme_mode_controller.dart';
import '../../../../app/theme/app_theme.dart';
import '../../domain/repositories/notice_debug_controls.dart';
import '../controllers/debug_switches.dart';
import '../controllers/notice_board_controller.dart';

/// Overflow menu in the board header (D-12): language, theme and the debug
/// switches that make the next load or save fail once (brief p.3).
class BoardMenu extends ConsumerWidget {
  const BoardMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final debug = ref.watch(noticeDebugControlsProvider);
    // Rebuilds when a switch is toggled or used up by a request.
    final anyArmed = ref.watch(debugSwitchesProvider).value?.anyArmed ?? false;
    final locale = context.locale;

    return PopupMenuButton<VoidCallback>(
      tooltip: anyArmed
          ? '${context.tr('menu.tooltip')} · ${context.tr('debug.armed_tooltip')}'
          : context.tr('menu.tooltip'),
      // A dot on the menu button while a debug switch is armed.
      icon: Badge(
        isLabelVisible: anyArmed,
        backgroundColor: context.appColors.errorIcon,
        child: const Icon(Icons.more_vert),
      ),
      // A fixed width: otherwise the menu sizes itself to its labels and
      // widens when an armed switch adds its note.
      constraints: BoxConstraints.tightFor(width: context.sizes.menuWidth),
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
          child: _DebugSwitchLabel(
            label: context.tr('debug.fail_next_load'),
            armed: debug.failNextLoad,
          ),
        ),
        CheckedPopupMenuItem(
          checked: debug.failNextSave,
          value: () => debug.failNextSave = !debug.failNextSave,
          child: _DebugSwitchLabel(
            label: context.tr('debug.fail_next_save'),
            armed: debug.failNextSave,
          ),
        ),
        CheckedPopupMenuItem(
          checked: debug.returnEmptyList,
          value: () => debug.returnEmptyList = !debug.returnEmptyList,
          child: _DebugSwitchLabel(
            label: context.tr('debug.return_empty'),
            armed: debug.returnEmptyList,
            // Unlike the fail-once switches, this one stays on until it is
            // turned off.
            armedNoteKey: 'debug.empty_on',
          ),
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

/// A debug switch label; armed switches say so in words, not only with the
/// check mark.
class _DebugSwitchLabel extends StatelessWidget {
  const _DebugSwitchLabel({
    required this.label,
    required this.armed,
    this.armedNoteKey = 'debug.armed',
  });

  final String label;
  final bool armed;
  final String armedNoteKey;

  @override
  Widget build(BuildContext context) {
    if (!armed) return Text(label);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        Text(
          context.tr(armedNoteKey),
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: context.appColors.armedText),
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
