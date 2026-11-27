import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/colors.dart';

/// Typography scale.
///  - Headings: Sora
///  - Body:     Inter
///
/// Usage guide:
///  displayLarge   → hero name
///  displaySmall   → big stat numbers
///  headlineLarge  → section titles
///  headlineSmall  → card titles (projects, experience)
///  titleLarge     → sub-card titles
///  titleMedium    → nav links, buttons
///  bodyLarge      → paragraphs
///  bodyMedium     → secondary paragraphs / bullets
///  labelLarge     → eyebrow text above section titles
///  labelMedium    → chips & badges
class MyTextTheme {
  MyTextTheme._();

  static TextTheme lightTextTheme = _build(
    MyColors.lightTextPrimary,
    MyColors.lightTextSecondary,
  );

  static TextTheme darkTextTheme = _build(
    MyColors.darkTextPrimary,
    MyColors.darkTextSecondary,
  );

  static TextTheme _build(Color primary, Color secondary) {
    TextStyle heading(double size, FontWeight weight, {double height = 1.2}) =>
        GoogleFonts.sora(
          fontSize: size,
          fontWeight: weight,
          color: primary,
          height: height,
          letterSpacing: -0.5,
        );

    TextStyle body(
      double size,
      FontWeight weight, {
      Color? color,
      double height = 1.6,
      double spacing = 0,
    }) => GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color ?? secondary,
      height: height,
      letterSpacing: spacing,
    );

    return TextTheme(
      displayLarge: heading(60, FontWeight.w700, height: 1.08),
      displayMedium: heading(46, FontWeight.w700, height: 1.1),
      displaySmall: heading(34, FontWeight.w700),
      headlineLarge: heading(38, FontWeight.w700),
      headlineMedium: heading(28, FontWeight.w700),
      headlineSmall: heading(21, FontWeight.w600, height: 1.3),
      titleLarge: heading(18, FontWeight.w600, height: 1.35),
      titleMedium: body(15, FontWeight.w600, color: primary, height: 1.4),
      titleSmall: body(14, FontWeight.w600, color: primary, height: 1.4),
      bodyLarge: body(17, FontWeight.w400, height: 1.7),
      bodyMedium: body(15, FontWeight.w400),
      bodySmall: body(13, FontWeight.w400, height: 1.5),
      labelLarge: body(13, FontWeight.w700, height: 1.2, spacing: 2),
      labelMedium: body(12.5, FontWeight.w600, color: primary, height: 1.2),
      labelSmall: body(11, FontWeight.w600, height: 1.2, spacing: 0.4),
    );
  }
}
