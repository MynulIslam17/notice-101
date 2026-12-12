import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/data/datasources/mock/mock_api_config.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_list_skeleton.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/notice_test_app.dart';

// Newest first (A-14): n_005 (read) is on top, n_012 (unread) second.
const _readTitle = 'Live class recording available';
const _unreadTitle = 'Exam syllabus updated';

/// Saves take 300 ms (fake time), so optimistic states can be observed.
const _slowSave = MockApiConfig(
  loadDelay: Duration.zero,
  saveDelay: Duration(milliseconds: 300),
);

Finder _card(String title) =>
    find.ancestor(of: find.text(title), matching: find.byType(NoticeCard));

Finder _newLabel(String title) =>
    find.descendant(of: _card(title), matching: find.text('New'));

Finder _badge(String count) => find.descendant(
  of: find.byType(UnreadCountBadge),
  matching: find.text(count),
);

String _bodyOf(WidgetTester tester, String title) =>
    tester.widget<NoticeCard>(_card(title)).notice.bodyEn;

/// The title's own animated style (Material adds another one higher up).
FontWeight? _titleWeight(WidgetTester tester, String title) => tester
    .widget<AnimatedDefaultTextStyle>(
      find
          .ancestor(
            of: find.text(title),
            matching: find.byType(AnimatedDefaultTextStyle),
          )
          .first,
    )
    .style
    .fontWeight;

Future<void> _pullToRefresh(WidgetTester tester) async {
  await tester.fling(find.byType(CustomScrollView), const Offset(0, 400), 1000);
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpNoticeTest);

  group('states (brief p.2)', () {
    testWidgets('skeletons stay visible while loading, then notices appear', (
      tester,
    ) async {
      await pumpNoticeApp(
        tester,
        config: const MockApiConfig(
          loadDelay: Duration(milliseconds: 600),
          saveDelay: Duration.zero,
        ),
        settle: false,
      );
      await tester.pump();
      expect(find.byType(NoticeListSkeleton), findsOneWidget);
      expect(find.bySemanticsLabel('Loading notices'), findsOneWidget);
      expect(find.byType(NoticeCard), findsNothing);
      expect(find.text('Mark all read'), findsNothing, reason: 'wireframe 4');

      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 700)),
      );
      await tester.pumpAndSettle();
      expect(find.byType(NoticeListSkeleton), findsNothing);
      expect(find.byType(NoticeCard), findsWidgets);
    });

    testWidgets('offline at launch shows the error state; Retry works after '
        'reconnecting', (tester) async {
      final app = await pumpNoticeApp(tester, online: false);
      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(find.text('Check your connection and try again.'), findsOneWidget);
      expect(find.byType(NoticeCard), findsNothing);

      app.online = true;
      await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't load notices"), findsNothing);
      expect(_badge('7'), findsOneWidget);
    });

    testWidgets('debug "fail next load" fails one reload only', (tester) async {
      await pumpNoticeApp(tester);
      await openMenu(tester);
      await tapMenuItem(tester, 'Fail next load');
      await openMenu(tester);
      await tapMenuItem(tester, 'Reload notices');
      expect(find.text("Couldn't load notices"), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
      await tester.pumpAndSettle();
      expect(find.byType(NoticeCard), findsWidgets);
    });

    testWidgets('an empty response shows the empty state; pull to refresh '
        'brings notices back', (tester) async {
      final app = await pumpNoticeApp(tester);
      await openMenu(tester);
      await tapMenuItem(tester, 'Return empty list');
      await openMenu(tester);
      await tapMenuItem(tester, 'Reload notices');
      expect(find.text('No notices yet'), findsOneWidget);
      expect(
        find.text('New notices from your school show up here'),
        findsOneWidget,
      );
      expect(find.byType(ChoiceChip), findsNothing, reason: 'wireframe 5');
      expect(find.text('Mark all read'), findsNothing);

      app.debug.returnEmptyList = false;
      await _pullToRefresh(tester);
      expect(find.text('No notices yet'), findsNothing);
      expect(find.byType(NoticeCard), findsWidgets);
    });
  });

  group('list and expansion (brief p.2, p.3)', () {
    testWidgets('newest first, unread badge, "New" and bold unread titles', (
      tester,
    ) async {
      await pumpNoticeApp(tester);
      expect(
        tester.getTopLeft(find.text(_readTitle)).dy,
        lessThan(tester.getTopLeft(find.text(_unreadTitle)).dy),
      );
      expect(_badge('7'), findsOneWidget);
      expect(find.text('6:15 PM · Exams'), findsOneWidget, reason: 'D-10');

      // Unread is obvious without colour alone: a text label and weight.
      expect(_newLabel(_unreadTitle), findsOneWidget);
      expect(_newLabel(_readTitle), findsNothing);
      expect(_titleWeight(tester, _unreadTitle), FontWeight.w700);
      expect(_titleWeight(tester, _readTitle), FontWeight.w500);
    });

    testWidgets('tapping a notice expands it in place and marks it read '
        'before the save completes', (tester) async {
      await pumpNoticeApp(tester, config: _slowSave);
      final body = _bodyOf(tester, _unreadTitle);
      expect(find.text(body), findsNothing);

      await tester.tap(_card(_unreadTitle));
      await tester.pump(const Duration(milliseconds: 50)); // save in flight
      expect(find.text(body), findsOneWidget, reason: 'expanded in place');
      expect(_newLabel(_unreadTitle), findsNothing, reason: 'optimistic');
      expect(_badge('6'), findsOneWidget, reason: 'badge counts down at once');

      await tester.pumpAndSettle();
      final preferences = await SharedPreferences.getInstance();
      expect(
        preferences.getString('notices.read_state'),
        contains('"n_012":true'),
        reason: 'saved for the next app start',
      );

      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(find.text(body), findsNothing, reason: 'second tap closes it');
      expect(_badge('6'), findsOneWidget);
    });

    testWidgets('a failed save rolls back kindly and Retry marks it read', (
      tester,
    ) async {
      final app = await pumpNoticeApp(tester);
      app.debug.failNextSave = true;

      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(_newLabel(_unreadTitle), findsOneWidget, reason: 'unread again');
      expect(_badge('7'), findsOneWidget);
      expect(
        find.text(_bodyOf(tester, _unreadTitle)),
        findsNothing,
        reason: 'collapsed, as in wireframe 3',
      );
      expect(find.text("Couldn't mark as read"), findsOneWidget);

      await tester.tap(find.widgetWithText(SnackBarAction, 'Retry'));
      await tester.pumpAndSettle();
      expect(_newLabel(_unreadTitle), findsNothing);
      expect(_badge('6'), findsOneWidget);
    });
  });

  group('filters and Mark all read (brief p.3)', () {
    testWidgets('the Unread chip filters, keeps an opened notice, and shows '
        '"You\'re all caught up"', (tester) async {
      await pumpNoticeApp(tester);
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text(_readTitle), findsNothing);
      expect(find.text(_unreadTitle), findsOneWidget);

      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(find.text(_unreadTitle), findsOneWidget, reason: 'D-13');

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up"), findsOneWidget);
      expect(find.byType(NoticeCard), findsNothing);
      expect(find.byType(UnreadCountBadge), findsNothing);
    });

    testWidgets('Mark all read is optimistic and blocks repeated taps', (
      tester,
    ) async {
      await pumpNoticeApp(tester, config: _slowSave);
      await tester.tap(find.text('Mark all read'));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(UnreadCountBadge), findsNothing, reason: 'optimistic');
      expect(
        tester
            .widget<TextButton>(
              find.widgetWithText(TextButton, 'Mark all read'),
            )
            .onPressed,
        isNull,
        reason: 'double taps are ignored while saving',
      );
      await tester.pumpAndSettle();
      expect(find.byType(UnreadCountBadge), findsNothing);
    });

    testWidgets('a failed Mark all read restores the unread notices; Retry '
        'succeeds', (tester) async {
      final app = await pumpNoticeApp(tester);
      app.debug.failNextSave = true;
      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();
      expect(_badge('7'), findsOneWidget);
      expect(_newLabel(_unreadTitle), findsOneWidget);
      expect(find.text("Couldn't mark all as read"), findsOneWidget);

      await tester.tap(find.widgetWithText(SnackBarAction, 'Retry'));
      await tester.pumpAndSettle();
      expect(find.byType(UnreadCountBadge), findsNothing);
    });
  });

  group('refresh', () {
    testWidgets('a failed refresh keeps the list and offers Retry', (
      tester,
    ) async {
      final app = await pumpNoticeApp(tester);
      app.online = false;
      await _pullToRefresh(tester);
      expect(find.text("Couldn't refresh notices"), findsOneWidget);
      expect(find.byType(NoticeCard), findsWidgets);

      app.online = true;
      await tester.tap(find.widgetWithText(SnackBarAction, 'Retry'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't refresh notices"), findsNothing);
      expect(find.byType(NoticeCard), findsWidgets);
    });
  });

  group('localization, theme and accessibility', () {
    testWidgets('Bangla shows Bangla notices, categories and digits', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pumpNoticeApp(tester);
      // The unread count's screen-reader label uses the locale's digits (K-19).
      expect(find.bySemanticsLabel(RegExp(r'\b7 unread')), findsOneWidget);
      await openMenu(tester);
      await tapMenuItem(tester, 'বাংলা');
      await settleLocalization(tester);

      expect(find.text('পরীক্ষার সিলেবাস হালনাগাদ'), findsOneWidget);
      expect(find.text('সব পঠিত করুন'), findsOneWidget);
      expect(find.text('অপঠিত'), findsOneWidget);
      expect(_badge('৭'), findsOneWidget);
      // Natural 12-hour Bangla time with a day period (D-39).
      expect(find.text('সন্ধ্যা ৬:১৫ · পরীক্ষা'), findsOneWidget);
      expect(find.text('বিকাল ৪:০০ · পরীক্ষা'), findsOneWidget);
      expect(find.text('সন্ধ্যা ৭:০০ · ক্লাস'), findsOneWidget);
      expect(find.textContaining('পরীক্ষা'), findsWidgets);
      expect(find.text('নতুন'), findsWidgets);
      expect(find.bySemanticsLabel(RegExp('৭টি অপঠিত')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('[0-9]টি অপঠিত')), findsNothing);
      semantics.dispose();
    });

    testWidgets('an armed debug switch is shown in the menu and on the '
        'menu button until it is used up', (tester) async {
      await pumpNoticeApp(tester);
      Finder dot() =>
          find.byWidgetPredicate((w) => w is Badge && w.isLabelVisible);
      expect(dot(), findsNothing);

      await openMenu(tester);
      await tapMenuItem(tester, 'Fail next load');
      expect(dot(), findsOneWidget, reason: 'visible with the menu closed');
      await openMenu(tester);
      expect(find.text('Armed: the next request is affected'), findsOneWidget);
      await tapMenuItem(tester, 'Reload notices'); // uses the switch up
      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(dot(), findsNothing, reason: 'fail-once switch was used');
    });

    testWidgets('the empty-list switch says it stays on, and does', (
      tester,
    ) async {
      await pumpNoticeApp(tester);
      await openMenu(tester);
      await tapMenuItem(tester, 'Return empty list');
      await openMenu(tester);
      expect(find.text('On: every load returns no notices'), findsOneWidget);
      expect(find.text('Armed: the next request is affected'), findsNothing);
      await tapMenuItem(tester, 'Reload notices');
      expect(find.text('No notices yet'), findsOneWidget);
      await openMenu(tester);
      expect(
        find.text('On: every load returns no notices'),
        findsOneWidget,
        reason: 'still on after a load',
      );
    });

    testWidgets('a chevron turns when a notice opens', (tester) async {
      await pumpNoticeApp(tester);
      double turns() => tester
          .widget<AnimatedRotation>(
            find.descendant(
              of: _card(_unreadTitle),
              matching: find.byType(AnimatedRotation),
            ),
          )
          .turns;
      expect(turns(), 0);
      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(turns(), 0.5);
    });

    testWidgets('menu section headers are real headers, not faded items '
        '(K-07)', (tester) async {
      await pumpNoticeApp(tester);
      await openMenu(tester);
      final header = tester.widget<Text>(find.text('Debug'));
      final context = tester.element(find.text('Debug'));
      expect(
        header.style?.color,
        Theme.of(context).colorScheme.onSurfaceVariant,
      );
      expect(
        tester.getSemantics(find.text('Debug')),
        matchesSemantics(label: 'Debug', isHeader: true),
      );
    });

    for (final dark in [false, true]) {
      testWidgets('meets tap-target, label and contrast guidelines '
          '(${dark ? 'dark' : 'light'})', (tester) async {
        final handle = tester.ensureSemantics();
        await pumpNoticeApp(tester);
        if (dark) {
          await openMenu(tester);
          await tapMenuItem(tester, 'Dark');
        }
        await tester.tap(_card(_unreadTitle));
        await tester.pumpAndSettle();

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });
    }
  });
}
