import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_preferences_provider.g.dart';

/// The app's single [SharedPreferences] instance.
///
/// It is loaded asynchronously in `main()` and injected with
/// `sharedPreferencesProvider.overrideWithValue(...)`, so every reader can
/// use it synchronously.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError('sharedPreferencesProvider is overridden in main()');
}
