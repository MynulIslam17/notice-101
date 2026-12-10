// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switches.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The current debug switches, updated when one is toggled or used up.

@ProviderFor(debugSwitches)
final debugSwitchesProvider = DebugSwitchesProvider._();

/// The current debug switches, updated when one is toggled or used up.

final class DebugSwitchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<DebugSwitches>,
          DebugSwitches,
          Stream<DebugSwitches>
        >
    with $FutureModifier<DebugSwitches>, $StreamProvider<DebugSwitches> {
  /// The current debug switches, updated when one is toggled or used up.
  DebugSwitchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchesHash();

  @$internal
  @override
  $StreamProviderElement<DebugSwitches> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<DebugSwitches> create(Ref ref) {
    return debugSwitches(ref);
  }
}

String _$debugSwitchesHash() => r'18609f5c32df7e37562002c892f06ebde8e2ef9e';
