import 'package:material_ui/material_ui.dart';

/// Design tokens and theme configuration derived from the Internly Stitch specs.
abstract final class InternlyColors {
  static const Color backgroundLevel0 = Color(0xFFF8F8F6);
  static const Color background = Color(0xFFFCF9F8);
  static const Color surface = Color(0xFFFCF9F8);
  static const Color surfaceDim = Color(0xFFDCD9D9);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF6F3F2);
  static const Color surfaceContainer = Color(0xFFF0EDED);
  static const Color surfaceContainerHigh = Color(0xFFEAE7E7);
  static const Color surfaceContainerHighest = Color(0xFFE5E2E1);
  static const Color surfaceVariant = Color(0xFFE5E2E1);

  static const Color inputBackground = Color(0xFFF1F1EF);

  static const Color primary = Color(0xFF4A605D);
  static const Color primaryContainer = Color(0xFF627975);
  static const Color onPrimaryContainer = Color(0xFFF4FFFC);
  static const Color primaryButton = Color(0xFF7A918D);
  static const Color primaryFixed = Color(0xFFCFE8E3);
  static const Color primaryFixedDim = Color(0xFFB3CBC7);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryFixed = Color(0xFF091F1C);
  static const Color onPrimaryFixedVariant = Color(0xFF354B48);

  static const Color secondary = Color(0xFF5E5E5E);
  static const Color secondaryContainer = Color(0xFFE3E2E2);
  static const Color secondaryFixedDim = Color(0xFFC7C6C6);

  static const Color tertiary = Color(0xFF72554D);
  static const Color tertiaryFixed = Color(0xFFFFDBD1);

  static const Color onBackground = Color(0xFF1B1B1C);
  static const Color onSurface = Color(0xFF1B1B1C);
  static const Color onSurfaceVariant = Color(0xFF424847);
  static const Color outline = Color(0xFF727877);
  static const Color outlineVariant = Color(0xFFC2C8C6);

  static const Color error = Color(0xFFBA1A1A);
}

abstract final class InternlyTextStyles {
  static const TextStyle display = TextStyle(
    fontSize: 32,
    height: 40 / 32,
    letterSpacing: -0.64,
    fontWeight: FontWeight.w700,
    color: InternlyColors.onSurface,
  );

  static const TextStyle displayMobile = TextStyle(
    fontSize: 28,
    height: 36 / 28,
    fontWeight: FontWeight.w700,
    color: InternlyColors.onSurface,
  );

  static const TextStyle headlineLg = TextStyle(
    fontSize: 24,
    height: 32 / 24,
    letterSpacing: -0.24,
    fontWeight: FontWeight.w600,
    color: InternlyColors.onBackground,
  );

  static const TextStyle headlineMd = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    color: InternlyColors.onBackground,
  );

  static const TextStyle bodyLg = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: InternlyColors.onSurfaceVariant,
  );

  static const TextStyle bodyMd = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    color: InternlyColors.onSurface,
  );

  static const TextStyle labelMd = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.24,
    fontWeight: FontWeight.w500,
    color: InternlyColors.onSurfaceVariant,
  );
}

abstract final class InternlyTheme {
  static const List<BoxShadow> level1Shadow = [
    BoxShadow(
      color: Color(0x08000000), // rgba(0, 0, 0, 0.03)
      offset: Offset(0, 4),
      blurRadius: 12,
    ),
  ];

  static const List<BoxShadow> bottomNavShadow = [
    BoxShadow(
      color: Color(0x0D000000), // rgba(0, 0, 0, 0.05)
      offset: Offset(0, -2),
      blurRadius: 10,
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: InternlyColors.backgroundLevel0,
      colorScheme: const ColorScheme.light(
        primary: InternlyColors.primary,
        onPrimary: InternlyColors.onPrimary,
        primaryContainer: InternlyColors.primaryContainer,
        secondary: InternlyColors.secondary,
        secondaryContainer: InternlyColors.secondaryContainer,
        tertiary: InternlyColors.tertiary,
        surface: InternlyColors.surface,
        onSurface: InternlyColors.onSurface,
        error: InternlyColors.error,
      ),
    );
  }
}
