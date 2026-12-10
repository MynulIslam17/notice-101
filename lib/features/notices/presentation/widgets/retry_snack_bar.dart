import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/errors/app_failure.dart';

/// Shows a friendly failure message with Retry (brief p.2: "a snackbar
/// offers Retry. No raw error."). Replaces any snackbar already showing.
void showRetrySnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onRetry,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(context.tr(messageKey)),
        duration: AppMotion.snackBar,
        persist: false,
        action: SnackBarAction(
          label: context.tr('actions.retry'),
          onPressed: onRetry,
        ),
      ),
    );
}

/// Confirms a swipe (O-02) with an Undo action. Replaces any snackbar
/// already showing.
void showUndoSnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onUndo,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(context.tr(messageKey)),
        duration: AppMotion.snackBar,
        persist: false,
        action: SnackBarAction(
          label: context.tr('actions.undo'),
          onPressed: onUndo,
        ),
      ),
    );
}

/// Runs a save whose rollback the controller already handles. On failure,
/// offers Retry, which runs [retry] (default: the same save) again, as often
/// as needed.
Future<void> runSaveWithRetry(
  BuildContext context, {
  required Future<AppFailure?> Function() save,
  Future<AppFailure?> Function()? retry,
  required String failureMessageKey,
}) async {
  final failure = await save();
  if (failure == null || !context.mounted) return;
  final retrySave = retry ?? save;
  showRetrySnackBar(
    context,
    messageKey: failureMessageKey,
    onRetry: () => runSaveWithRetry(
      context,
      save: retrySave,
      failureMessageKey: failureMessageKey,
    ),
  );
}
