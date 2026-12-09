import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization.dart';
import '../../../../app/settings/theme_mode_controller.dart';

/// Overflow menu in the board header (D-12): language and theme now; the
/// debug switches are added with the data layer.
class BoardMenu extends ConsumerWidget {
  const BoardMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = context.locale;

    return PopupMenuButton<VoidCallback>(
      tooltip: context.tr('menu.tooltip'),
      icon: const Icon(Icons.more_vert),
      onSelected: (action) => action(),
      // The builder's own context belongs to the popup route, which is gone
      // by the time onSelected runs, so actions use the screen's [context].
      itemBuilder: (_) => [
        _header(context.tr('menu.language')),
        for (final option in AppLocalization.supportedLocales)
          CheckedPopupMenuItem(
            checked: locale == option,
            value: () => context.setLocale(option),
            child: Text(context.tr('language.${option.languageCode}')),
          ),
        const PopupMenuDivider(),
        _header(context.tr('menu.theme')),
        for (final mode in ThemeMode.values)
          CheckedPopupMenuItem(
            checked: themeMode == mode,
            value: () =>
                ref.read(themeModeControllerProvider.notifier).select(mode),
            child: Text(context.tr('theme.${mode.name}')),
          ),
      ],
    );
  }

  PopupMenuEntry<VoidCallback> _header(String label) {
    return PopupMenuItem(enabled: false, height: 32, child: Text(label));
  }
}
