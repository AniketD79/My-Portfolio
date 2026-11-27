import 'package:flutter/material.dart';

import '../../constants/colors.dart';

/// Extra semantic colours that Material's ColorScheme doesn't cover.
/// Access with `context.appColors` (see helpers/context_extensions.dart).
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.background,
    required this.surface,
    required this.card,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.glow,
  });

  final Color background;
  final Color surface;
  final Color card;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;

  /// Soft glow used behind hero visuals and hovered cards.
  final Color glow;

  static const light = AppColorsExtension(
    background: MyColors.lightBackground,
    surface: MyColors.lightSurface,
    card: MyColors.lightCard,
    border: MyColors.lightBorder,
    textPrimary: MyColors.lightTextPrimary,
    textSecondary: MyColors.lightTextSecondary,
    glow: Color(0x266C63FF),
  );

  static const dark = AppColorsExtension(
    background: MyColors.darkBackground,
    surface: MyColors.darkSurface,
    card: MyColors.darkCard,
    border: MyColors.darkBorder,
    textPrimary: MyColors.darkTextPrimary,
    textSecondary: MyColors.darkTextSecondary,
    glow: Color(0x406C63FF),
  );

  @override
  AppColorsExtension copyWith({
    Color? background,
    Color? surface,
    Color? card,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? glow,
  }) {
    return AppColorsExtension(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      glow: glow ?? this.glow,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      glow: Color.lerp(glow, other.glow, t)!,
    );
  }
}
