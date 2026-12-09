import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/app/localization.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  final preferences = await SharedPreferences.getInstance();
  await tester.runAsync(() async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: AppLocalization.wrap(const NoticeApp()),
      ),
    );
    // Let easy_localization finish loading the JSON assets.
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pumpAndSettle();
}

/// A locale change loads translations in two asynchronous steps
/// (easy_localization's controller, then Flutter's Localizations widget), each
/// doing real asset I/O. Alternate real-time waits with frames until both are
/// done.
Future<void> _settleLocalization(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.more_vert));
  await tester.pumpAndSettle();
}

/// Taps the whole menu entry (the text itself does not receive pointers).
Future<void> _tapMenuItem(WidgetTester tester, String label) async {
  await tester.tap(
    find.ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate((w) => w is CheckedPopupMenuItem),
    ),
  );
  // Lets the menu close, which is when onSelected runs.
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('starts in English with the Notices heading', (tester) async {
    await _pumpApp(tester);
    expect(find.text('Notices'), findsOneWidget);
  });

  testWidgets('switching to Bangla localizes the heading', (tester) async {
    await _pumpApp(tester);
    await _openMenu(tester);
    await _tapMenuItem(tester, 'বাংলা');
    await _settleLocalization(tester);
    expect(find.text('নোটিশ'), findsOneWidget);
  });

  testWidgets('theme choice switches mode and is persisted', (tester) async {
    await _pumpApp(tester);
    await _openMenu(tester);
    await _tapMenuItem(tester, 'Dark');

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('theme_mode'), 'dark');
  });
}
