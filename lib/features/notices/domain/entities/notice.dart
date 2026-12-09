import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Notice categories used by the mock data (brief p.4).
enum NoticeCategory { classes, exams, general }

/// A bilingual notice as the app uses it.
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,

    /// Time of day only: the brief's data has no date (A-05, D-10).
    required Duration publishedAt,
    required bool isRead,
  }) = _Notice;
}
