import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/notice_debug_controls.dart';

part 'debug_switches.g.dart';

/// A snapshot of the debug switches (D-12), for showing which are armed.
typedef DebugSwitches = ({
  bool failNextLoad,
  bool failNextSave,
  bool returnEmptyList,
});

extension DebugSwitchesArmed on DebugSwitches {
  /// True while any switch changes the next response.
  bool get anyArmed => failNextLoad || failNextSave || returnEmptyList;
}

/// The current debug switches, updated when one is toggled or used up.
@riverpod
Stream<DebugSwitches> debugSwitches(Ref ref) async* {
  final controls = ref.watch(noticeDebugControlsProvider);
  DebugSwitches snapshot() => (
    failNextLoad: controls.failNextLoad,
    failNextSave: controls.failNextSave,
    returnEmptyList: controls.returnEmptyList,
  );
  yield snapshot();
  await for (final _ in controls.changes) {
    yield snapshot();
  }
}
