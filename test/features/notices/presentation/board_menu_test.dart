import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/theme/app_theme.dart';

import '../../../helpers/notice_test_app.dart';

// Its own file (own isolate): easy_localization keeps state between tests in
// one file, so a second language switch there does not take effect.
void main() {
  setUp(setUpNoticeTest);

  testWidgets('the menu keeps one width whatever the switches, language '
      'or theme', (tester) async {
    // The test font draws every glyph a full em wide, which already fills
    // the widest automatic menu; small text shows how the width would
    // otherwise follow the labels.
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpNoticeApp(tester);
    double menuWidth() => tester
        .getSize(find.byWidgetPredicate((w) => w is PopupMenuItem).first)
        .width;
    final widths = <String, double>{};

    Future<void> measure(String state) async {
      await openMenu(tester);
      widths[state] = menuWidth();
      // Close the menu without choosing anything.
      await tester.tapAt(Offset.zero);
      await tester.pumpAndSettle();
    }

    // The three debug switches follow the two language and three theme
    // items, in every language.
    Future<void> toggleAllSwitches() async {
      for (var i = 5; i < 8; i++) {
        await openMenu(tester);
        await tester.tap(
          find.byWidgetPredicate((w) => w is CheckedPopupMenuItem).at(i),
        );
        await tester.pumpAndSettle();
      }
    }

    await measure('en light');
    await toggleAllSwitches();
    await measure('en light armed');
    await openMenu(tester);
    await tapMenuItem(tester, 'Dark');
    await measure('en dark armed');
    await toggleAllSwitches();
    await measure('en dark');
    await openMenu(tester);
    await tapMenuItem(tester, 'বাংলা');
    await settleLocalization(tester);
    expect(find.text('সব পঠিত করুন'), findsOneWidget);
    await measure('bn dark');
    await toggleAllSwitches();
    await openMenu(tester);
    expect(find.text('চালু: পরের অনুরোধে প্রভাব ফেলবে'), findsNWidgets(2));
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();
    await measure('bn dark armed');

    final expected = tester
        .element(find.byIcon(Icons.more_vert))
        .sizes
        .menuWidth;
    expect(widths.values.toSet(), {expected}, reason: '$widths');
  });
}
