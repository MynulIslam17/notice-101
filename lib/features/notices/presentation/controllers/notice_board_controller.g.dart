// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// State and actions of the notice board.
///
/// Actions that save return the [AppFailure] when the save failed (after the
/// rollback), so the UI can offer Retry; they return null otherwise.

@ProviderFor(NoticeBoardController)
final noticeBoardControllerProvider = NoticeBoardControllerProvider._();

/// State and actions of the notice board.
///
/// Actions that save return the [AppFailure] when the save failed (after the
/// rollback), so the UI can offer Retry; they return null otherwise.
final class NoticeBoardControllerProvider
    extends $AsyncNotifierProvider<NoticeBoardController, NoticeBoardState> {
  /// State and actions of the notice board.
  ///
  /// Actions that save return the [AppFailure] when the save failed (after the
  /// rollback), so the UI can offer Retry; they return null otherwise.
  NoticeBoardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noAutomaticRetry,
        name: r'noticeBoardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardControllerHash();

  @$internal
  @override
  NoticeBoardController create() => NoticeBoardController();
}

String _$noticeBoardControllerHash() =>
    r'f0950a5856956571f7449df72f26a018d9b5a1a1';

/// State and actions of the notice board.
///
/// Actions that save return the [AppFailure] when the save failed (after the
/// rollback), so the UI can offer Retry; they return null otherwise.

abstract class _$NoticeBoardController
    extends $AsyncNotifier<NoticeBoardState> {
  FutureOr<NoticeBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticeBoardState>, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoardState>, NoticeBoardState>,
              AsyncValue<NoticeBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
