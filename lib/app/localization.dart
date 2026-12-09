import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

/// easy_localization setup shared by `main()` and tests.
abstract final class AppLocalization {
  static const english = Locale('en');
  static const bangla = Locale('bn');
  static const supportedLocales = [english, bangla];
  static const path = 'assets/translations';

  /// English is the default; a choice made in the app is saved by
  /// easy_localization and restored on the next start (D-12, A-18).
  static Widget wrap(Widget child) {
    return EasyLocalization(
      supportedLocales: supportedLocales,
      path: path,
      fallbackLocale: english,
      startLocale: english,
      child: child,
    );
  }
}
