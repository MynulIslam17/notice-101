// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_preferences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's single [SharedPreferences] instance.
///
/// It is loaded asynchronously in `main()` and injected with
/// `sharedPreferencesProvider.overrideWithValue(...)`, so every reader can
/// use it synchronously.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// The app's single [SharedPreferences] instance.
///
/// It is loaded asynchronously in `main()` and injected with
/// `sharedPreferencesProvider.overrideWithValue(...)`, so every reader can
/// use it synchronously.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// The app's single [SharedPreferences] instance.
  ///
  /// It is loaded asynchronously in `main()` and injected with
  /// `sharedPreferencesProvider.overrideWithValue(...)`, so every reader can
  /// use it synchronously.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'60d26a02c14d9595a0d6c465954e4382229646fc';
