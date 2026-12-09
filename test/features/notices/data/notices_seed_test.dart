import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// The five starter records exactly as given in the brief (p.4).
const _starterFromBrief = [
  {
    'id': 'n_001',
    'category': 'classes',
    'title_en': 'Class rescheduled',
    'title_bn': 'ক্লাসের সময় পরিবর্তন',
    'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
    'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
    'published_at': '09:45:00',
    'is_read': false,
  },
  {
    'id': 'n_002',
    'category': 'general',
    'title_en': 'Holiday notice',
    'title_bn': 'ছুটির বিজ্ঞপ্তি',
    'body_en': 'Classes will be off on Monday for the national holiday.',
    'body_bn': 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
    'published_at': '11:59:59',
    'is_read': true,
  },
  {
    'id': 'n_003',
    'category': 'exams',
    'title_en': 'Exam reminder',
    'title_bn': 'পরীক্ষার অনুস্মারক',
    'body_en':
        'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
    'body_bn': 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
    'published_at': '16:00:01',
    'is_read': false,
  },
  {
    'id': 'n_004',
    'category': 'general',
    'title_en': 'App update available',
    'title_bn': 'অ্যাপের নতুন সংস্করণ এসেছে',
    'body_en': 'Update the app to get the latest fixes and features.',
    'body_bn': 'সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন।',
    'published_at': '17:30:00',
    'is_read': true,
  },
  {
    'id': 'n_005',
    'category': 'classes',
    'title_en': 'Live class recording available',
    'title_bn': 'লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে',
    'body_en': "Yesterday's English class recording is now available.",
    'body_bn': 'গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে।',
    'published_at': '19:00:00',
    'is_read': true,
  },
];

List<Map<String, dynamic>> _loadSeed() {
  final json = jsonDecode(File('assets/data/notices.json').readAsStringSync());
  return (json['notices'] as List).cast<Map<String, dynamic>>();
}

void main() {
  final seed = _loadSeed();

  test('has 12 notices with unique ids (brief p.3 Data)', () {
    expect(seed, hasLength(12));
    expect(seed.map((n) => n['id']).toSet(), hasLength(12));
  });

  test('keeps the five starter records from the brief unchanged', () {
    expect(seed.take(5).toList(), equals(_starterFromBrief));
  });

  test('every record uses exactly the brief field names', () {
    const fields = {
      'id',
      'category',
      'title_en',
      'title_bn',
      'body_en',
      'body_bn',
      'published_at',
      'is_read',
    };
    for (final notice in seed) {
      expect(notice.keys.toSet(), fields, reason: notice['id'] as String);
    }
  });

  test('every record converts to a valid entity', () {
    final notices = seed.map((n) => NoticeDto.fromJson(n).toEntity()).toList();
    expect(notices.where((n) => !n.isRead), hasLength(7));
    expect(notices.first.publishedAt, const Duration(hours: 9, minutes: 45));
    expect(
      notices.map((n) => n.category).toSet(),
      NoticeCategory.values.toSet(),
    );
    expect(
      notices.every((n) => n.titleBn.isNotEmpty && n.bodyBn.isNotEmpty),
      isTrue,
    );
  });

  test('rejects malformed published_at values', () {
    final bad = {...seed.first, 'published_at': '25:00:00'};
    expect(() => NoticeDto.fromJson(bad).toEntity(), throwsFormatException);
  });
}
