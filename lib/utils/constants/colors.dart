import 'package:flutter/material.dart';

/// Central colour palette for the portfolio.
/// Use these instead of hard-coded colours anywhere in the UI.
class MyColors {
  MyColors._();

  // ---------------------------------------------------------------------------
  // Brand
  // ---------------------------------------------------------------------------
  static const Color primary = Color(0xFF6C63FF); // indigo / violet
  static const Color secondary = Color(0xFF00C2A8); // teal (healthcare)
  static const Color accent = Color(0xFF38BDF8); // sky (connectivity)
  static const Color warm = Color(0xFFFF8A65); // coral highlight

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, accent, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient textGradient = LinearGradient(
    colors: [Color(0xFF8B7CFF), accent, secondary],
  );

  // ---------------------------------------------------------------------------
  // Dark theme surfaces
  // ---------------------------------------------------------------------------
  static const Color darkBackground = Color(0xFF0B0E1A);
  static const Color darkSurface = Color(0xFF121729);
  static const Color darkCard = Color(0xFF161C31);
  static const Color darkBorder = Color(0xFF242C48);
  static const Color darkTextPrimary = Color(0xFFF1F3FA);
  static const Color darkTextSecondary = Color(0xFF9AA3BF);

  // ---------------------------------------------------------------------------
  // Light theme surfaces
  // ---------------------------------------------------------------------------
  static const Color lightBackground = Color(0xFFF6F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE3E6F0);
  static const Color lightTextPrimary = Color(0xFF12152B);
  static const Color lightTextSecondary = Color(0xFF5B6380);

  // ---------------------------------------------------------------------------
  // Status
  // ---------------------------------------------------------------------------
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ---------------------------------------------------------------------------
  // Skill level badges
  // ---------------------------------------------------------------------------
  static const Color levelProfessional = secondary;
  static const Color levelExpanding = primary;
  static const Color levelExploring = warm;

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
}
