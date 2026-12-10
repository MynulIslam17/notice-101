import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_list_skeleton.dart';
import 'package:notice_101/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';

/// End-to-end check of the real app on a device or simulator: the real
/// `main()`, the real 5-second mock API, real storage and platform plugins,
/// driven only through the UI. Run per device:
///
///   `fvm flutter test integration_test -d DEVICE_ID`
///
/// Network loss cannot be simulated from inside a test, so the error state is
/// reached with the debug switch here (airplane mode is a manual check).
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('core flows, error recovery and persistence', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    final started = DateTime.now();
    await app.main();
    await tester.pump();

    // Loading: the skeleton stays for the whole 5-second mock delay.
    await _wait(tester, const Duration(seconds: 3));
    expect(find.byType(NoticeListSkeleton), findsOneWidget);
    expect(find.text('Exam reminder'), findsNothing);
    await _pumpUntil(tester, find.text('Exam reminder'));
    expect(
      DateTime.now().difference(started),
      greaterThanOrEqualTo(const Duration(seconds: 5)),
    );
    expect(_count('7'), isTrue, reason: '7 unread at start');

    // Open in place: the body shows and the badge counts down at once.
    await _tap(tester, find.text('Exam reminder'));
    expect(find.textContaining('Model Test 2 starts tomorrow'), findsOneWidget);
    expect(_count('6'), isTrue);
    await _tap(tester, find.text('Exam reminder')); // close

    // Failed save: rolls back, snackbar offers Retry, Retry saves.
    await _menu(tester, 'Fail next save');
    await _tap(tester, find.text('Exam syllabus updated'), settle: false);
    await _pumpUntil(tester, find.text("Couldn't mark as read"));
    await _settle(tester);
    expect(_count('6'), isTrue, reason: 'rolled back to unread');
    await _tap(tester, find.text('Retry'));
    await _wait(tester, const Duration(seconds: 1));
    expect(_count('5'), isTrue, reason: 'Retry saved it');
    await _tap(tester, find.text('Exam syllabus updated')); // close

    // Swipe to read, then Undo.
    await _swipe(tester, 'Class rescheduled');
    await _pumpUntil(tester, find.text('Marked as read'));
    await _settle(tester);
    expect(_count('4'), isTrue);
    await _tap(tester, find.text('Undo'));
    await _wait(tester, const Duration(seconds: 1));
    expect(_count('5'), isTrue, reason: 'Undo made it unread again');

    // Swipe a read notice to unread, then Undo.
    await _swipe(tester, 'Live class recording available');
    await _pumpUntil(tester, find.text('Marked as unread'));
    await _settle(tester);
    expect(_count('6'), isTrue);
    await _tap(tester, find.text('Undo'));
    await _wait(tester, const Duration(seconds: 1));
    expect(_count('5'), isTrue);

    // Category chip and the attachment chip.
    await _tap(tester, find.text('Exams'));
    expect(find.text('Class rescheduled'), findsNothing);
    await _tap(tester, find.text('Exam routine published'));
    await _tap(tester, find.text('exam-routine.pdf'));
    expect(find.text('Link copied'), findsOneWidget);
    expect(_count('4'), isTrue);
    await _tap(tester, find.text('Exam routine published')); // close
    await _tap(tester, find.text('Exams')); // clear the category

    // Pull to refresh keeps the list.
    await tester.fling(
      find.text('Live class recording available'),
      const Offset(0, 500),
      1500,
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(RefreshProgressIndicator), findsOneWidget);
    await _pumpUntil(tester, find.byType(RefreshProgressIndicator), gone: true);
    expect(find.text('Exam reminder'), findsOneWidget);
    expect(_count('4'), isTrue);

    // Failed load: error state, then Retry loads again.
    await _menu(tester, 'Fail next load');
    await _menu(tester, 'Reload notices');
    await _pumpUntil(tester, find.text("Couldn't load notices"));
    await _tap(tester, find.text('Retry'), settle: false);
    await _pumpUntil(tester, find.text('Exam reminder'));

    // Empty list.
    await _menu(tester, 'Return empty list');
    await _menu(tester, 'Reload notices');
    await _pumpUntil(tester, find.text('No notices yet'));
    await _menu(tester, 'Return empty list');
    await _menu(tester, 'Reload notices');
    await _pumpUntil(tester, find.text('Exam reminder'));

    // Mark all read: rollback, Retry, then the caught-up view.
    await _menu(tester, 'Fail next save');
    await _tap(tester, find.text('Mark all read'), settle: false);
    await _pumpUntil(tester, find.text("Couldn't mark all as read"));
    await _settle(tester);
    expect(_count('4'), isTrue, reason: 'mark-all rolled back');
    await _tap(tester, find.text('Retry'));
    await _wait(tester, const Duration(seconds: 1));
    await _tap(tester, find.text('Unread'));
    expect(find.text("You're all caught up"), findsOneWidget);

    // Read state is stored for the next launch (12 of 12 read).
    final stored = jsonDecode(
      prefs.getString('notices.read_state')!,
    ) as Map<String, Object?>;
    expect(stored.values.where((v) => v == true).length, 12);

    // Bangla and dark mode switch live (and persist for the next launch).
    await _menu(tester, 'বাংলা');
    await _wait(tester, const Duration(milliseconds: 500));
    expect(find.text('নোটিশ'), findsWidgets);
    await _menu(tester, 'ডার্ক');
    final context = tester.element(find.text('নোটিশ').first);
    expect(Theme.of(context).brightness, Brightness.dark);

    // Both choices reach the platform store (re-read from the platform).
    await _wait(tester, const Duration(seconds: 1));
    await prefs.reload();
    expect(prefs.getString('theme_mode'), 'dark');
    expect(prefs.getString('locale'), isNotNull);
  });
}

bool _count(String n) => find.text(n).evaluate().isNotEmpty;

/// Real time passes on a device, so wait in short frames.
Future<void> _wait(WidgetTester tester, Duration duration) async {
  final end = DateTime.now().add(duration);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
}

Future<void> _pumpUntil(
  WidgetTester tester,
  Finder finder, {
  bool gone = false,
  Duration timeout = const Duration(seconds: 15),
}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    final found = finder.evaluate().isNotEmpty;
    if (found != gone) return;
    await tester.pump(const Duration(milliseconds: 100));
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  fail('Timed out waiting for $finder${gone ? ' to go' : ''}');
}

Future<void> _settle(WidgetTester tester) =>
    _wait(tester, const Duration(milliseconds: 600));

Future<void> _tap(
  WidgetTester tester,
  Finder finder, {
  bool settle = true,
}) async {
  await _show(tester, finder);
  await tester.tap(finder.first);
  await tester.pump();
  if (settle) await _settle(tester);
}

Future<void> _menu(WidgetTester tester, String item) async {
  await tester.tap(find.byIcon(Icons.more_vert));
  await _settle(tester);
  await tester.tap(
    find.ancestor(
      of: find.text(item),
      matching: find.byWidgetPredicate((w) => w is PopupMenuItem),
    ),
  );
  await tester.pump();
  await _settle(tester);
}

/// Brings [finder] on screen. The notice list is lazy, so a card that has
/// scrolled away no longer exists: jump the list to the top, then scroll down
/// until it is built. (A drag at the top would start a pull to refresh.)
Future<void> _show(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    final list = find
        .descendant(
          of: find.byType(RefreshIndicator),
          matching: find.byType(Scrollable),
        )
        .first;
    tester.state<ScrollableState>(list).position.jumpTo(0);
    await tester.pump();
    if (finder.evaluate().isEmpty) {
      await tester.scrollUntilVisible(finder, 200, scrollable: list);
    }
  }
  await tester.ensureVisible(finder.first);
  await tester.pump();
}

Future<void> _swipe(WidgetTester tester, String title) async {
  await _show(tester, find.text(title));
  await tester.fling(find.text(title), const Offset(-500, 0), 2500);
  await tester.pump();
}
