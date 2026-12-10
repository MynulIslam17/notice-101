import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/localization/app_localization.dart';
import 'core/storage/shared_preferences_provider.dart';
import 'features/notices/data/notice_data_layer.dart';
import 'features/notices/domain/repositories/notice_debug_controls.dart';
import 'features/notices/domain/repositories/notice_repository.dart';

/// Composition root: platform services and the data layer are created here
/// and injected through the domain providers, so the presentation layer never
/// imports the data layer (brief p.3).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final notices = NoticeDataLayer.create(
    seedJson: await NoticeDataLayer.loadSeed(),
    preferences: preferences,
  );

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        noticeRepositoryProvider.overrideWithValue(notices.repository),
        noticeDebugControlsProvider.overrideWithValue(notices.debugControls),
      ],
      child: AppLocalization.wrap(const NoticeApp()),
    ),
  );
}
