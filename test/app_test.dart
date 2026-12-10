import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/notice_test_app.dart';

void main() {
  setUp(setUpNoticeTest);

  testWidgets('starts in English with the Notices heading', (tester) async {
    await pumpNoticeApp(tester);
    expect(find.text('Notices'), findsOneWidget);
  });

  testWidgets('switching to Bangla localizes the heading', (tester) async {
    await pumpNoticeApp(tester);
    await openMenu(tester);
    await tapMenuItem(tester, 'বাংলা');
    await settleLocalization(tester);
    expect(find.text('নোটিশ'), findsOneWidget);
  });

  testWidgets('theme choice switches mode and is persisted', (tester) async {
    await pumpNoticeApp(tester);
    await openMenu(tester);
    await tapMenuItem(tester, 'Dark');

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('theme_mode'), 'dark');
  });
}
