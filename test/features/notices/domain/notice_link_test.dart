import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_link.dart';

Notice _withBody(String body) => Notice(
  id: 'x',
  category: NoticeCategory.general,
  titleEn: 't',
  titleBn: 't',
  bodyEn: body,
  bodyBn: body,
  publishedAt: Duration.zero,
  isRead: false,
);

void main() {
  test('finds the first link and trims trailing punctuation', () {
    final notice = _withBody('See https://school.example/a/b.pdf. Thanks');
    expect(notice.link, Uri.parse('https://school.example/a/b.pdf'));
    expect(_withBody('No link here.').link, isNull);
  });

  test('labels a link by file name, or host without a path', () {
    expect(
      linkLabel(Uri.parse('https://school.example/f/exam.pdf')),
      'exam.pdf',
    );
    expect(linkLabel(Uri.parse('https://school.example/')), 'school.example');
  });

  test('removes links from the displayed body', () {
    expect(
      bodyWithoutLinks('Results are out. https://school.example/r'),
      'Results are out.',
    );
  });

  test('the mock data has links in three added notices only, never in the '
      'brief starter records', () {
    final json = jsonDecode(
      File('assets/data/notices.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final withLinks = [
      for (final n in (json['notices'] as List).cast<Map<String, dynamic>>())
        if ((n['body_en'] as String).contains('https://')) n['id'],
    ];
    expect(withLinks, ['n_006', 'n_009', 'n_011']);
  });
}
