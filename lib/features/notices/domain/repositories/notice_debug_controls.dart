import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_debug_controls.g.dart';

/// The brief's "small debug switch" (p.3 Data): makes the next load or save
/// fail exactly once, so the error state and rollback can be shown without
/// random errors. Also offers an empty response for the empty state (D-06).
abstract interface class NoticeDebugControls {
  /// The next `GET /notices` fails once, then this resets to false.
  bool get failNextLoad;
  set failNextLoad(bool value);

  /// The next save (`POST .../read`, `.../unread` or `/read-all`) fails
  /// once, then this resets to false.
  bool get failNextSave;
  set failNextSave(bool value);

  /// While true, `GET /notices` returns an empty list.
  bool get returnEmptyList;
  set returnEmptyList(bool value);

  /// Emits whenever a switch changes, including when a fail-once switch is
  /// used up by a request, so the UI can show which switches are armed.
  Stream<void> get changes;
}

/// Overridden in `main()` with the mock API, which implements these controls.
@Riverpod(keepAlive: true)
NoticeDebugControls noticeDebugControls(Ref ref) {
  throw UnimplementedError(
    'noticeDebugControlsProvider is overridden in main()',
  );
}
