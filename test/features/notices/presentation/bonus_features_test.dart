import 'package:flutter/semantics.dart' show SemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/presentation/widgets/attachment_chip.dart';
import 'package:notice_101/features/notices/presentation/widgets/board_side_panel.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/notice_test_app.dart';

// n_005 (read, classes) is first; n_012 (unread, exams) second.
const _readTitle = 'Live class recording available';
const _unreadTitle = 'Exam syllabus updated';
const _attachmentTitle = 'Exam routine published'; // n_006, has a link

Finder _card(String title) =>
    find.ancestor(of: find.text(title), matching: find.byType(NoticeCard));

bool _isUnread(WidgetTester tester, String title) =>
    !tester.widget<NoticeCard>(_card(title)).notice.isRead;

Finder _chip(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(ChoiceChip));

Future<void> _swipe(WidgetTester tester, String title) async {
  await tester.drag(_card(title), const Offset(-600, 0));
  await tester.pumpAndSettle();
}

List<String> _visibleTitles(WidgetTester tester) => [
  for (final card in tester.widgetList<NoticeCard>(find.byType(NoticeCard)))
    card.notice.titleEn,
];

void main() {
  setUp(setUpNoticeTest);

  group('category filter chips (O-01)', () {
    testWidgets('chips follow the wireframe order and filter the list', (
      tester,
    ) async {
      await pumpNoticeApp(tester);
      final labels = [
        for (final chip in tester.widgetList<ChoiceChip>(
          find.descendant(
            of: find.byType(NoticeFilterBar),
            matching: find.byType(ChoiceChip),
          ),
        ))
          (chip.label is Text) ? (chip.label as Text).data : 'Unread',
      ];
      expect(labels, ['All', 'Unread', 'Exams', 'Classes', 'General']);

      // Classes: n_001, n_005, n_007, n_010 (two unread).
      await tester.tap(_chip('Classes'));
      await tester.pumpAndSettle();
      final classes = _visibleTitles(tester);
      expect(classes, hasLength(4));
      expect(classes, contains(_readTitle));
      expect(classes, isNot(contains(_unreadTitle)));

      // Combined with Unread: unread class notices only.
      await tester.tap(_chip('Unread'));
      await tester.pumpAndSettle();
      expect(_visibleTitles(tester), [
        'New live class added',
        'Class rescheduled',
      ]);

      // Tapping the selected category again clears it.
      await tester.tap(_chip('Classes'));
      await tester.pumpAndSettle();
      expect(_visibleTitles(tester), contains(_unreadTitle));
      expect(tester.widget<ChoiceChip>(_chip('Classes')).selected, isFalse);
    });

    testWidgets('the side panel shows the category chips in the expanded '
        'layout and the filter survives a resize', (tester) async {
      await pumpNoticeApp(tester, size: const Size(1194, 834));
      expect(
        find.descendant(
          of: find.byType(BoardSidePanel),
          matching: find.text('Classes'),
        ),
        findsOneWidget,
      );
      await tester.tap(_chip('Classes'));
      await tester.pumpAndSettle();
      expect(_visibleTitles(tester), hasLength(4));

      setWindowSize(tester, phoneSize);
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(_chip('Classes')).selected, isTrue);
      expect(_visibleTitles(tester), hasLength(4));
    });
  });

  group('swipe to mark read or unread with Undo (O-02)', () {
    testWidgets('swiping an unread notice marks it read; Undo restores it', (
      tester,
    ) async {
      await pumpNoticeApp(tester);
      await _swipe(tester, _unreadTitle);
      expect(_isUnread(tester, _unreadTitle), isFalse);
      expect(find.text('Marked as read'), findsOneWidget);
      expect(find.text('6'), findsOneWidget, reason: 'badge counts down');

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(_isUnread(tester, _unreadTitle), isTrue);
      expect(find.text('7'), findsOneWidget);
    });

    testWidgets('swiping a read notice marks it unread and saves it', (
      tester,
    ) async {
      await pumpNoticeApp(tester);
      await _swipe(tester, _readTitle);
      expect(_isUnread(tester, _readTitle), isTrue);
      expect(find.text('Marked as unread'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      final preferences = await SharedPreferences.getInstance();
      expect(
        preferences.getString('notices.read_state'),
        contains('"n_005":false'),
        reason: 'saved through the mock API',
      );
    });

    testWidgets('a slow drag past the threshold and a pause before release '
        'still toggles', (tester) async {
      await pumpNoticeApp(tester);
      final gesture = await tester.startGesture(
        tester.getCenter(_card(_readTitle)),
      );
      for (var i = 0; i < 10; i++) {
        await gesture.moveBy(const Offset(-25, 0));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pump(const Duration(milliseconds: 500)); // hold
      await gesture.up();
      await tester.pumpAndSettle();
      expect(_isUnread(tester, _readTitle), isTrue);
    });

    testWidgets('a failed swipe save rolls back and offers Retry', (
      tester,
    ) async {
      final app = await pumpNoticeApp(tester);
      app.debug.failNextSave = true;
      await _swipe(tester, _unreadTitle);
      expect(_isUnread(tester, _unreadTitle), isTrue, reason: 'rolled back');
      expect(find.text("Couldn't mark as read"), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(_isUnread(tester, _unreadTitle), isFalse);
    });

    testWidgets('under the Unread filter a swiped notice leaves the list and '
        'Undo brings it back', (tester) async {
      await pumpNoticeApp(tester);
      await tester.tap(_chip('Unread'));
      await tester.pumpAndSettle();
      await _swipe(tester, _unreadTitle);
      expect(find.text(_unreadTitle), findsNothing);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text(_unreadTitle), findsOneWidget);
    });

    testWidgets('an opened notice leaves Unread after swiping unread and '
        'then read', (tester) async {
      await pumpNoticeApp(tester);
      await tester.tap(_chip('Unread'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_unreadTitle));
      await tester.pumpAndSettle();

      expect(find.textContaining('Chapter 5'), findsOneWidget);
      expect(_isUnread(tester, _unreadTitle), isFalse);

      await _swipe(tester, _unreadTitle);
      expect(_isUnread(tester, _unreadTitle), isTrue);
      expect(find.textContaining('Chapter 5'), findsNothing);

      await _swipe(tester, _unreadTitle);
      expect(find.text('Marked as read'), findsOneWidget);
      expect(find.text(_unreadTitle), findsNothing);
    });

    testWidgets('screen readers get the same action', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpNoticeApp(tester);
      final node = tester.getSemantics(_card(_unreadTitle));
      final actions = node.getSemanticsData().customSemanticsActionIds;
      expect(actions, isNotEmpty);
      handle.dispose();
    });

    testWidgets('swipe works in the expanded tablet layout', (tester) async {
      await pumpNoticeApp(tester, size: const Size(1194, 834));
      await _swipe(tester, _unreadTitle);
      expect(_isUnread(tester, _unreadTitle), isFalse);
      expect(
        find.descendant(
          of: find.byType(BoardSidePanel),
          matching: find.text('6'),
        ),
        findsWidgets,
      );
    });
  });

  group('attachment chips (O-03)', () {
    testWidgets('a notice with a link shows a clip in its meta line and a '
        'chip instead of the raw link when open', (tester) async {
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      await pumpNoticeApp(tester);
      await tester.scrollUntilVisible(
        find.text(_attachmentTitle),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.descendant(
          of: _card(_attachmentTitle),
          matching: find.byIcon(Icons.attach_file_rounded),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: _card(_readTitle),
          matching: find.byIcon(Icons.attach_file_rounded),
        ),
        findsNothing,
      );

      await tester.ensureVisible(_card(_attachmentTitle));
      await tester.pumpAndSettle();
      await tester.tap(_card(_attachmentTitle));
      await tester.pumpAndSettle();
      expect(find.byType(AttachmentChip), findsOneWidget);
      expect(find.text('exam-routine.pdf'), findsOneWidget);
      expect(find.textContaining('https://'), findsNothing);

      await tester.ensureVisible(find.byType(AttachmentChip));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AttachmentChip));
      await tester.pumpAndSettle();
      expect(copied, ['https://school.example/files/exam-routine.pdf']);
      expect(find.text('Link copied'), findsOneWidget);
    });

    testWidgets('screen readers reach the chip as its own button', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      await pumpNoticeApp(tester);
      await tester.scrollUntilVisible(
        find.text(_attachmentTitle),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(_card(_attachmentTitle));
      await tester.pumpAndSettle();
      await tester.tap(_card(_attachmentTitle));
      await tester.pumpAndSettle();

      final chip = tester.getSemantics(find.byType(AttachmentChip));
      expect(
        chip,
        isSemantics(
          label: 'Attachment: exam-routine.pdf',
          hint: 'Copies the link',
          isButton: true,
          hasTapAction: true,
        ),
      );
      expect(
        tester.getSemantics(_card(_attachmentTitle)).label,
        isNot(contains('Attachment:')),
        reason: 'the chip is not merged into the card',
      );

      tester
          .renderObject(find.byType(AttachmentChip))
          .owner!
          .semanticsOwner!
          .performAction(chip.id, SemanticsAction.tap);
      await tester.pumpAndSettle();
      expect(copied, ['https://school.example/files/exam-routine.pdf']);
      handle.dispose();
    });
  });
}
