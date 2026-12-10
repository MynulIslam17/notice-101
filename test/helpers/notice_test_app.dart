import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/app/localization/app_localization.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/features/notices/data/datasources/mock/mock_api_config.dart';
import 'package:notice_101/features/notices/data/notice_data_layer.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _seedJson = File('assets/data/notices.json').readAsStringSync();

/// The running test app, with handles to steer the mock API.
class NoticeTestApp {
  NoticeTestApp(this.data);

  final NoticeDataLayer data;

  /// What the connectivity interceptor sees (airplane mode on/off).
  bool online = true;

  NoticeDebugControls get debug => data.debugControls;
}

/// A typical phone: 393 × 852 dp (the mobile layout, < 600 dp wide).
const phoneSize = Size(393, 852);

/// Sets the test window to [size] logical pixels (dp).
void setWindowSize(WidgetTester tester, Size size) {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = size * 3;
}

/// Pumps the whole app (real router, theme, localization and data chain)
/// with an instant mock API, unless [config] says otherwise.
Future<NoticeTestApp> pumpNoticeApp(
  WidgetTester tester, {
  MockApiConfig config = MockApiConfig.instant,
  bool online = true,
  bool settle = true,
  Size size = phoneSize,
}) async {
  setWindowSize(tester, size);
  addTearDown(tester.view.reset);

  final preferences = await SharedPreferences.getInstance();
  late final NoticeTestApp app;
  final data = NoticeDataLayer.create(
    seedJson: _seedJson,
    preferences: preferences,
    config: config,
    isOnline: () async => app.online,
  );
  app = NoticeTestApp(data)..online = online;

  await tester.runAsync(() async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
          noticeRepositoryProvider.overrideWithValue(data.repository),
          noticeDebugControlsProvider.overrideWithValue(data.debugControls),
        ],
        child: AppLocalization.wrap(const NoticeApp()),
      ),
    );
    // Let easy_localization finish loading the JSON assets.
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  if (settle) await tester.pumpAndSettle();
  return app;
}

/// A locale change loads translations in two asynchronous steps
/// (easy_localization's controller, then Flutter's Localizations widget), each
/// doing real asset I/O. Alternate real-time waits with frames until both are
/// done.
Future<void> settleLocalization(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> openMenu(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.more_vert));
  await tester.pumpAndSettle();
}

/// Taps a whole menu entry (the text itself does not receive pointers).
Future<void> tapMenuItem(WidgetTester tester, String label) async {
  await tester.tap(
    find.ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate((w) => w is PopupMenuItem),
    ),
  );
  // Lets the menu close, which is when onSelected runs.
  await tester.pumpAndSettle();
}

/// Common test setup: empty storage, quiet easy_localization.
Future<void> setUpNoticeTest() async {
  SharedPreferences.setMockInitialValues({});
  EasyLocalization.logger.enableBuildModes = [];
  await EasyLocalization.ensureInitialized();
}
