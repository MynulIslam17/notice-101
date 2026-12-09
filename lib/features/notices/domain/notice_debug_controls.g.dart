// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_debug_controls.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridden in `main()` with the mock API, which implements these controls.

@ProviderFor(noticeDebugControls)
final noticeDebugControlsProvider = NoticeDebugControlsProvider._();

/// Overridden in `main()` with the mock API, which implements these controls.

final class NoticeDebugControlsProvider
    extends
        $FunctionalProvider<
          NoticeDebugControls,
          NoticeDebugControls,
          NoticeDebugControls
        >
    with $Provider<NoticeDebugControls> {
  /// Overridden in `main()` with the mock API, which implements these controls.
  NoticeDebugControlsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugControlsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugControlsHash();

  @$internal
  @override
  $ProviderElement<NoticeDebugControls> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeDebugControls create(Ref ref) {
    return noticeDebugControls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugControls value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugControls>(value),
    );
  }
}

String _$noticeDebugControlsHash() =>
    r'6ed9216f278ef388decae778a7fa43716e10083f';
