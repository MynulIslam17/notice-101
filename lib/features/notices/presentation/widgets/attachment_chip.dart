import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/notice_link.dart';

/// The attachment chip of a notice with a link (bonus O-03, D-50).
///
/// The links in the mock data are fictional (`.example` domain), so tapping
/// the chip copies the link instead of opening a browser; no extra package is
/// needed.
class AttachmentChip extends StatelessWidget {
  const AttachmentChip({super.key, required this.link});

  final Uri link;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.tr('feedback.link_copied')),
          persist: false,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final label = linkLabel(link);
    // Its own node with its own tap action: excludeSemantics drops the
    // chip's built-in action, and without `container` the label would merge
    // into the card, leaving screen-reader users unable to copy the link.
    return Semantics(
      container: true,
      label: context.tr('notice.attachment', args: [label]),
      hint: context.tr('notice.attachment_hint'),
      excludeSemantics: true,
      button: true,
      onTap: () => _copy(context),
      child: ActionChip(
        avatar: const Icon(Icons.attach_file_rounded),
        label: Text(label),
        tooltip: link.toString(),
        onPressed: () => _copy(context),
      ),
    );
  }
}
