import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/presentation/formatters/notice_time_format.dart';

void main() {
  test('Bangla day periods follow CLDR bn boundaries (D-39)', () {
    final expected = {
      0: BanglaDayPeriod.night,
      3: BanglaDayPeriod.night,
      4: BanglaDayPeriod.dawn,
      5: BanglaDayPeriod.dawn,
      6: BanglaDayPeriod.morning,
      11: BanglaDayPeriod.morning,
      12: BanglaDayPeriod.noon,
      15: BanglaDayPeriod.noon,
      16: BanglaDayPeriod.afternoon,
      17: BanglaDayPeriod.afternoon,
      18: BanglaDayPeriod.evening,
      19: BanglaDayPeriod.evening,
      20: BanglaDayPeriod.night,
      23: BanglaDayPeriod.night,
    };
    expected.forEach((hour, period) {
      expect(BanglaDayPeriod.of(hour), period, reason: 'hour $hour');
    });
  });
}
