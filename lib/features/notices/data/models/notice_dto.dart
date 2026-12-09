import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// A notice exactly as it appears in the JSON (brief p.4 field names).
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  /// Throws [FormatException] or [ArgumentError] for malformed data.
  Notice toEntity() {
    return Notice(
      id: id,
      category: NoticeCategory.values.byName(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: _parseTimeOfDay(publishedAt),
      isRead: isRead,
    );
  }

  /// Parses "HH:mm:ss" into the time since midnight.
  static Duration _parseTimeOfDay(String value) {
    final parts = value.split(':').map(int.tryParse).toList();
    if (parts.length != 3 || parts.contains(null)) {
      throw FormatException('Invalid published_at', value);
    }
    final [hours, minutes, seconds] = parts.cast<int>();
    if (hours > 23 || minutes > 59 || seconds > 59) {
      throw FormatException('Invalid published_at', value);
    }
    return Duration(hours: hours, minutes: minutes, seconds: seconds);
  }
}
