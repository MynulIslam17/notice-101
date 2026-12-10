import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/theme/app_theme.dart';
import 'package:notice_101/features/notices/presentation/widgets/board_side_panel.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';

import '../../../helpers/notice_test_app.dart';

const _unreadTitle = 'Exam syllabus updated';

// Logical sizes (dp) around the breakpoints (D-20) and real devices.
const _phoneLandscape = Size(852, 393); // ≥ 840 → expanded
const _medium = Size(600, 960); // breakpoint edge → medium
const _justCompact = Size(599, 960);
const _iPadPortrait = Size(834, 1194); // iPad Pro 11" → medium
const _iPadLandscape = Size(1194, 834); // → expanded
const _expandedEdge = Size(840, 1000);

Finder _card(String title) =>
    find.ancestor(of: find.text(title), matching: find.byType(NoticeCard));

bool _isExpanded(WidgetTester tester, String title) =>
    tester.widget<NoticeCard>(_card(title)).isExpanded;

Future<void> _resize(WidgetTester tester, Size size) async {
  setWindowSize(tester, size);
  await tester.pumpAndSettle();
}

void main() {
  setUp(setUpNoticeTest);

  test('window size classes follow the breakpoints (D-20)', () {
    expect(
      WindowSizeClass.fromWidth(_justCompact.width),
      WindowSizeClass.compact,
    );
    expect(WindowSizeClass.fromWidth(_medium.width), WindowSizeClass.medium);
    expect(WindowSizeClass.fromWidth(839), WindowSizeClass.medium);
    expect(
      WindowSizeClass.fromWidth(_expandedEdge.width),
      WindowSizeClass.expanded,
    );
  });

  group('layout by width (D-21)', () {
    testWidgets('compact (< 600 dp): app bar header and chips above the list', (
      tester,
    ) async {
      await pumpNoticeApp(tester, size: _justCompact);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(BoardSidePanel), findsNothing);
      expect(find.byType(NoticeFilterBar), findsOneWidget);
    });

    testWidgets('medium (iPad portrait): the mobile structure, centred and '
        'width-limited', (tester) async {
      await pumpNoticeApp(tester, size: _iPadPortrait);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(BoardSidePanel), findsNothing);
      final card = tester.getRect(_card(_unreadTitle));
      expect(card.width, lessThanOrEqualTo(720));
      // Header and cards share one left edge (found on the iPad simulator).
      expect(tester.getTopLeft(find.text('Notices')).dx, closeTo(card.left, 1));
      // Centred: equal space left and right.
      expect((card.left - (834 - card.right)).abs(), lessThan(1));
    });

    testWidgets('expanded (iPad landscape): side panel with heading, summary, '
        'chips and Mark all read; list at a readable width', (tester) async {
      await pumpNoticeApp(tester, size: _iPadLandscape);
      expect(find.byType(AppBar), findsNothing);
      final panel = find.byType(BoardSidePanel);
      expect(panel, findsOneWidget);
      for (final text in ['Notices', 'unread notices', 'All']) {
        expect(
          find.descendant(of: panel, matching: find.text(text)),
          findsOneWidget,
          reason: text,
        );
      }
      expect(
        find.descendant(of: panel, matching: find.text('Mark all read')),
        findsOneWidget,
      );
      expect(tester.getSize(_card(_unreadTitle)).width, lessThanOrEqualTo(760));
    });

    testWidgets(
      'expanded layout also serves phone landscape without overflow',
      (tester) async {
        await pumpNoticeApp(tester, size: _phoneLandscape);
        expect(find.byType(BoardSidePanel), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('notices still open in place in the expanded layout', (
      tester,
    ) async {
      await pumpNoticeApp(tester, size: _iPadLandscape);
      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(_isExpanded(tester, _unreadTitle), isTrue);
      expect(
        find.descendant(
          of: find.byType(BoardSidePanel),
          matching: find.text('6'),
        ),
        findsNWidgets(2), // summary + chip badge
      );
    });

    testWidgets('loading, empty and error show only the heading and menu in '
        'the side panel (D-36)', (tester) async {
      final app = await pumpNoticeApp(tester, size: _iPadLandscape);
      app.debug.returnEmptyList = true;
      await openMenu(tester);
      await tapMenuItem(tester, 'Reload notices');
      expect(find.text('No notices yet'), findsOneWidget);
      expect(find.text('Mark all read'), findsNothing);
      expect(find.byType(NoticeFilterBar), findsNothing);
    });
  });

  group('state is kept when the window changes (D-22)', () {
    testWidgets('filter, opened notice and read state survive compact → '
        'expanded → medium → compact', (tester) async {
      await pumpNoticeApp(tester);
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      await tester.tap(_card(_unreadTitle));
      await tester.pumpAndSettle();
      expect(_isExpanded(tester, _unreadTitle), isTrue);

      for (final size in [_iPadLandscape, _iPadPortrait, phoneSize]) {
        await _resize(tester, size);
        expect(_isExpanded(tester, _unreadTitle), isTrue, reason: '$size');
        final unreadChip = tester.widget<ChoiceChip>(
          find.ancestor(
            of: find.text('Unread'),
            matching: find.byType(ChoiceChip),
          ),
        );
        expect(unreadChip.selected, isTrue, reason: '$size');
        expect(find.text('6'), findsWidgets, reason: '$size');
      }
      expect(tester.takeException(), isNull);
    });
  });

  for (final dark in [false, true]) {
    testWidgets('expanded layout meets accessibility guidelines '
        '(${dark ? 'dark' : 'light'})', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpNoticeApp(tester, size: _iPadLandscape);
      if (dark) {
        await openMenu(tester);
        await tapMenuItem(tester, 'Dark');
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  }

  testWidgets('Bangla in the expanded layout', (tester) async {
    await pumpNoticeApp(tester, size: _iPadLandscape);
    await openMenu(tester);
    await tapMenuItem(tester, 'বাংলা');
    await settleLocalization(tester);
    final panel = find.byType(BoardSidePanel);
    expect(
      find.descendant(of: panel, matching: find.text('৭')),
      findsNWidgets(2), // summary + chip badge,
    );
    expect(
      find.descendant(of: panel, matching: find.text('অপঠিত নোটিশ')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
