import 'package:material_ui/material_ui.dart';

/// Suggested palette from the brief (p.1, "Design direction").
abstract final class AppPalette {
  static const primary = Color(0xFF0891B2);
  static const lightAccent = Color(0xFFE6F6FA);
  static const darkForeground = Color(0xFF0F2530);
  static const error = Color(0xFFE5484D);
}

/// Spacing scale exposed through the theme, so widgets never hard-code
/// spacing values (brief p.3: "Colours and spacing from the theme").
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.radius = 12,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double radius;

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? radius,
  }) {
    return AppSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      radius: radius ?? this.radius,
    );
  }

  @override
  AppSpacing lerp(AppSpacing? other, double t) => other ?? this;
}

extension AppThemeContext on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.primary,
          onPrimary: Colors.white,
          primaryContainer: AppPalette.lightAccent,
          onPrimaryContainer: AppPalette.darkForeground,
          surface: Colors.white,
          onSurface: AppPalette.darkForeground,
          error: AppPalette.error,
          onError: Colors.white,
        );
    return _build(scheme);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.dark,
        ).copyWith(
          surface: AppPalette.darkForeground,
          onSurface: AppPalette.lightAccent,
          error: AppPalette.error,
        );
    return _build(scheme);
  }

  static ThemeData _build(ColorScheme scheme) {
    const spacing = AppSpacing();
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [spacing],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
