import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/board_menu.dart';

/// The single notice board screen.
///
/// Foundation milestone: heading and settings menu only. The notice list,
/// filters and states are added in later milestones.
class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        actions: const [BoardMenu()],
      ),
      body: const SizedBox.shrink(),
    );
  }
}
