import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/errors/app_failure.dart';

/// Shows a short message, replacing any snackbar already showing. With an
/// action (Retry, Undo) it stays longer, [AppMotion.snackBar] (D-38).
void showFeedbackSnackBar(
  BuildContext context, {
  required String messageKey,
  String? actionKey,
  VoidCallback? onAction,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(context.tr(messageKey)),
        duration: onAction == null
            ? AppMotion.snackBarBrief
            : AppMotion.snackBar,
        persist: false,
        action: onAction == null
            ? null
            : SnackBarAction(
                label: context.tr(actionKey!),
                onPressed: onAction,
              ),
      ),
    );
}

/// A friendly failure message with Retry (brief p.2: "a snackbar offers
/// Retry. No raw error.").
void showRetrySnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onRetry,
}) => showFeedbackSnackBar(
  context,
  messageKey: messageKey,
  actionKey: 'actions.retry',
  onAction: onRetry,
);

/// Confirms a swipe (O-02) with Undo.
void showUndoSnackBar(
  BuildContext context, {
  required String messageKey,
  required VoidCallback onUndo,
}) => showFeedbackSnackBar(
  context,
  messageKey: messageKey,
  actionKey: 'actions.undo',
  onAction: onUndo,
);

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
