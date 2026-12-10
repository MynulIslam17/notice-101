import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Bangla day periods (Unicode CLDR `bn` format day periods), used for a
/// natural 12-hour Bangla time such as "সকাল ৯:৪৫" or "বিকাল ৪:০০" (D-39).
enum BanglaDayPeriod {
  dawn, // ভোর 04:00–05:59
  morning, // সকাল 06:00–11:59
  noon, // দুপুর 12:00–15:59
  afternoon, // বিকাল 16:00–17:59
  evening, // সন্ধ্যা 18:00–19:59
  night; // রাত 20:00–03:59

  static BanglaDayPeriod of(int hour) => switch (hour) {
    >= 4 && < 6 => dawn,
    >= 6 && < 12 => morning,
    >= 12 && < 16 => noon,
    >= 16 && < 18 => afternoon,
    >= 18 && < 20 => evening,
    _ => night,
  };
}

/// Formats a notice's `published_at` (a time of day, D-10).
///
/// English: the platform format, e.g. "6:15 PM" (follows the device's 24-hour
/// setting). Bangla: always a natural 12-hour time with a day period and
/// Bangla digits, e.g. "সন্ধ্যা ৬:১৫" (D-39).
String formatNoticeTime(BuildContext context, Duration publishedAt) {
  final time = TimeOfDay(
    hour: publishedAt.inHours % 24,
    minute: publishedAt.inMinutes.remainder(60),
  );
  final localizations = MaterialLocalizations.of(context);
  if (context.locale.languageCode != 'bn') {
    return localizations.formatTimeOfDay(
      time,
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
  }
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  return context.tr(
    'time.format',
    namedArgs: {
      'period': context.tr('time.period.${BanglaDayPeriod.of(time.hour).name}'),
      'time':
          '${localizations.formatDecimal(hour)}:'
          '${localizations.formatMinute(time)}',
    },
  );
}
