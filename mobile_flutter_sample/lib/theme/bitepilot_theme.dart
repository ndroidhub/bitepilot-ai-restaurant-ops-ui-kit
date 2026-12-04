import 'package:flutter/material.dart';

/// Editorial Neo-Brutalist & Retro-Cartoon Color System for BitePilot AI.
class BitePilotColors {
  BitePilotColors._();

  // Light Mode Surfaces
  static const Color alabaster = Color(0xFFF4F5F0);
  static const Color sageStudio = Color(0xFFCAD6CC);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF141519);
  static const Color mutedLight = Color(0xFF5A5D66);

  // Dark Mode Surfaces
  static const Color deepCarbon = Color(0xFF0D0E12);
  static const Color cardCarbon = Color(0xFF161821);
  static const Color elevatedPill = Color(0xFF222533);
  static const Color darkBorder = Color(0xFF2E3346);
  static const Color mutedDark = Color(0xFF9CA3AF);

  // Signature Editorial Accent Blocks (Matched to Reference)
  static const Color coral = Color(0xFFF26444);
  static const Color coralSoft = Color(0xFFF58268);
  static const Color periwinkle = Color(0xFF6D74F2);
  static const Color butter = Color(0xFFF7D154);
  static const Color mint = Color(0xFF9BE15D);
  static const Color iceBlue = Color(0xFFBCE6FA);
}

class BitePilotTypography {
  BitePilotTypography._();

  static TextStyle display(
    BuildContext context, {
    double size = 24,
    FontWeight weight = FontWeight.w700,
    Color? color,
    double height = 1.08,
    double letterSpacing = -0.4,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontFamily: 'BitePilotDisplay',
      fontSize: size,
      fontWeight: weight,
      color: color ?? (isDark ? BitePilotColors.alabaster : BitePilotColors.ink),
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle syne(
    BuildContext context, {
    double size = 28,
    FontWeight weight = FontWeight.w800,
    Color? color,
    double height = 1.02,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontFamily: 'BitePilotDisplay',
      fontSize: size,
      fontWeight: weight,
      color: color ?? (isDark ? BitePilotColors.alabaster : BitePilotColors.ink),
      height: height,
      letterSpacing: -0.6,
    );
  }

  static TextStyle body(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double height = 1.35,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontFamily: 'BitePilotBody',
      fontSize: size,
      fontWeight: weight,
      color: color ?? (isDark ? BitePilotColors.alabaster : BitePilotColors.ink),
      height: height,
    );
  }

  static TextStyle mono(
    BuildContext context, {
    double size = 13,
    FontWeight weight = FontWeight.w700,
    Color? color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontFamily: 'BitePilotMono',
      fontSize: size,
      fontWeight: weight,
      color: color ?? (isDark ? BitePilotColors.alabaster : BitePilotColors.ink),
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}

class BitePilotTheme {
  BitePilotTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'BitePilotBody',
      scaffoldBackgroundColor: BitePilotColors.alabaster,
      colorScheme: const ColorScheme.light(
        primary: BitePilotColors.ink,
        secondary: BitePilotColors.coral,
        tertiary: BitePilotColors.periwinkle,
        surface: BitePilotColors.cardLight,
        onSurface: BitePilotColors.ink,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'BitePilotBody',
      scaffoldBackgroundColor: BitePilotColors.deepCarbon,
      colorScheme: const ColorScheme.dark(
        primary: BitePilotColors.alabaster,
        secondary: BitePilotColors.coral,
        tertiary: BitePilotColors.periwinkle,
        surface: BitePilotColors.cardCarbon,
        onSurface: BitePilotColors.alabaster,
      ),
    );
  }
}
