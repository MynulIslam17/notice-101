import 'package:material_ui/material_ui.dart';

/// Suggested palette from the brief (p.1, "Design direction"), plus the
/// accessible text shade approved in D-25.
abstract final class AppPalette {
  static const primary = Color(0xFF0891B2);
  static const lightAccent = Color(0xFFE6F6FA);
  static const darkForeground = Color(0xFF0F2530);
  static const error = Color(0xFFE5484D);

  /// D-25: #0891B2 is 3.68:1 on white, so text and filled controls that
  /// carry text use this darker shade of the same hue (5.36:1).
  static const primaryText = Color(0xFF0E7490);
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

/// Component colours that have no [ColorScheme] role. Every text/background
/// pair meets WCAG AA in both themes (contrast table in the tracker).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.card,
    required this.cardBorder,
    required this.unreadCardBorder,
    required this.categoryIcon,
    required this.categoryIconBackground,
    required this.errorIcon,
    required this.errorIconBackground,
    required this.skeleton,
    required this.menu,
    required this.armedText,
  });

  static const light = AppColors(
    card: Color(0xFFFFFFFF),
    cardBorder: Color(0xFFE1E8EB),
    unreadCardBorder: Color(0xFFBDD3DB),
    categoryIcon: AppPalette.primary,
    categoryIconBackground: AppPalette.lightAccent,
    errorIcon: AppPalette.error,
    errorIconBackground: Color(0xFFFDECEC),
    skeleton: Color(0xFFDCE4E9),
    menu: Color(0xFFFFFFFF),
    armedText: Color(0xFFB42318),
  );

  static const dark = AppColors(
    card: Color(0xFF15303C),
    cardBorder: Color(0xFF223F4B),
    unreadCardBorder: Color(0xFF3A5D69),
    categoryIcon: Color(0xFF5CC8DE),
    categoryIconBackground: Color(0xFF173E4B),
    errorIcon: Color(0xFFFF7A7E),
    errorIconBackground: Color(0xFF3D2329),
    skeleton: Color(0xFF213E4A),
    menu: Color(0xFF1B3846),
    armedText: Color(0xFFFFA3A6),
  );

  final Color card;
  final Color cardBorder;

  /// Unread cards get a slightly stronger outline (an extra cue; the "New"
  /// label and bold title carry the meaning without colour).
  final Color unreadCardBorder;
  final Color categoryIcon;
  final Color categoryIconBackground;
  final Color errorIcon;
  final Color errorIconBackground;
  final Color skeleton;
  final Color menu;

  /// Text that warns a debug failure switch is armed (AA on the menu).
  final Color armedText;

  @override
  AppColors copyWith({Color? card}) => this;

  @override
  AppColors lerp(AppColors? other, double t) => other ?? this;
}

/// Fixed component sizes, so widgets never hard-code dimensions.
@immutable
class AppSizes extends ThemeExtension<AppSizes> {
  const AppSizes({
    this.categoryIcon = 40,
    this.categoryGlyph = 20,
    this.stateIllustration = 88,
    this.stateGlyph = 40,
    this.stateTextMaxWidth = 320,
    this.skeletonLine = 12,
    this.badgeMinWidth = 20,
    this.metaGlyph = 14,
    this.mediumContentMaxWidth = 720,
    this.listMaxWidth = 760,
    this.sidePanelWidth = 300,
    this.menuWidth = 280,
  });

  final double categoryIcon;
  final double categoryGlyph;
  final double stateIllustration;
  final double stateGlyph;
  final double stateTextMaxWidth;
  final double skeletonLine;
  final double badgeMinWidth;

  /// Small icons inside a card's meta line (attachment hint).
  final double metaGlyph;

  /// Medium windows: the mobile layout in a centred column (D-21).
  final double mediumContentMaxWidth;

  /// Expanded windows: readable maximum width of the notice list (D-21).
  final double listMaxWidth;

  /// Expanded windows: the side panel with heading, summary and filters.
  final double sidePanelWidth;

  /// Header menu width, fixed so the menu does not resize when an armed
  /// debug switch adds its note or the language changes. Material's widest
  /// automatic menu (5 × 56 dp), which the armed state already used.
  final double menuWidth;

  @override
  AppSizes copyWith() => this;

  @override
  AppSizes lerp(AppSizes? other, double t) => other ?? this;
}

/// Width breakpoints, defined once (D-20, Material 3 window size classes).
abstract final class AppBreakpoints {
  static const double medium = 600;
  static const double expanded = 840;
}

/// The layout is chosen from the available width only, never from the device
/// type (MASTER §11).
enum WindowSizeClass {
  /// < 600 dp: the mobile layout (wireframes).
  compact,

  /// 600–839 dp: the mobile structure in a centred column.
  medium,

  /// ≥ 840 dp: side panel + notice list.
  expanded;

  static WindowSizeClass fromWidth(double width) {
    if (width >= AppBreakpoints.expanded) return expanded;
    if (width >= AppBreakpoints.medium) return medium;
    return compact;
  }

  static WindowSizeClass of(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);
}

/// Animation timings shared by all interactions.
abstract final class AppMotion {
  static const short = Duration(milliseconds: 150);
  static const medium = Duration(milliseconds: 250);
  static const skeletonPulse = Duration(milliseconds: 900);
  static const curve = Curves.easeOutCubic;

  /// How long a snackbar with an action (Retry, Undo) stays on screen.
  static const snackBar = Duration(seconds: 6);

  /// A confirmation without an action (Material's default length).
  static const snackBarBrief = Duration(seconds: 4);
}

extension AppThemeContext on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
  AppSizes get sizes => Theme.of(this).extension<AppSizes>()!;
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppPalette.primaryText,
          onPrimary: Colors.white,
          primaryContainer: AppPalette.lightAccent,
          onPrimaryContainer: AppPalette.darkForeground,
          surface: const Color(0xFFF5F8FA),
          onSurface: AppPalette.darkForeground,
          onSurfaceVariant: const Color(0xFF51666F),
          outline: const Color(0xFF7A9099),
          outlineVariant: const Color(0xFFE1E8EB),
          error: AppPalette.error,
          onError: Colors.white,
          inverseSurface: AppPalette.darkForeground,
          onInverseSurface: Colors.white,
          inversePrimary: const Color(0xFF67E8F9),
        );
    return _build(scheme, AppColors.light);
  }

  static ThemeData dark() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppPalette.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF5CC8DE),
          onPrimary: AppPalette.darkForeground,
          primaryContainer: const Color(0xFF164E5E),
          onPrimaryContainer: AppPalette.lightAccent,
          surface: AppPalette.darkForeground,
          onSurface: AppPalette.lightAccent,
          onSurfaceVariant: const Color(0xFFA3BAC3),
          outline: const Color(0xFF5C7883),
          outlineVariant: const Color(0xFF223F4B),
          error: const Color(0xFFFF7A7E),
          onError: AppPalette.darkForeground,
          inverseSurface: AppPalette.lightAccent,
          onInverseSurface: AppPalette.darkForeground,
          inversePrimary: AppPalette.primaryText,
        );
    return _build(scheme, AppColors.dark);
  }

  static ThemeData _build(ColorScheme scheme, AppColors colors) {
    const spacing = AppSpacing();
    final base = ThemeData(colorScheme: scheme);
    final text = base.textTheme;
    final radius = BorderRadius.circular(spacing.radius);

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      // A light brand tint for press feedback instead of the default grey.
      splashColor: scheme.primary.withValues(alpha: 0.10),
      highlightColor: scheme.primary.withValues(alpha: 0.06),
      extensions: [spacing, colors, const AppSizes()],
      textTheme: text.copyWith(
        titleMedium: text.titleMedium?.copyWith(height: 1.3),
        bodyMedium: text.bodyMedium?.copyWith(height: 1.45),
        bodySmall: text.bodySmall?.copyWith(
          height: 1.35,
          color: scheme.onSurfaceVariant,
        ),
      ),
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
      chipTheme: ChipThemeData(
        showCheckmark: false,
        shape: const StadiumBorder(),
        padding: EdgeInsets.symmetric(horizontal: spacing.xs),
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : Colors.transparent,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide(color: scheme.primary)
              : BorderSide(color: scheme.outline),
        ),
        // Unselected chips use labelStyle, selected ones secondaryLabelStyle.
        labelStyle: text.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
        secondaryLabelStyle: text.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: scheme.onPrimary,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: EdgeInsets.symmetric(horizontal: spacing.xl),
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      // K-07: an opaque, palette-based menu surface instead of the seeded
      // tinted grey.
      popupMenuTheme: PopupMenuThemeData(
        color: colors.menu,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: text.bodyLarge?.copyWith(color: scheme.onSurface),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }
}
