import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../constants/sizes.dart';
import 'custom_themes/app_colors_extension.dart';
import 'custom_themes/button_themes.dart';
import 'custom_themes/input_decoration_theme.dart';
import 'custom_themes/text_theme.dart';

class AAppTheme {
  AAppTheme._();

  static ThemeData get lightTheme => _build(
    brightness: Brightness.light,
    colors: AppColorsExtension.light,
    textTheme: MyTextTheme.lightTextTheme,
  );

  static ThemeData get darkTheme => _build(
    brightness: Brightness.dark,
    colors: AppColorsExtension.dark,
    textTheme: MyTextTheme.darkTextTheme,
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppColorsExtension colors,
    required TextTheme textTheme,
  }) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: MyColors.primary,
          brightness: brightness,
        ).copyWith(
          primary: MyColors.primary,
          secondary: MyColors.secondary,
          tertiary: MyColors.accent,
          surface: colors.surface,
          onSurface: colors.textPrimary,
          outline: colors.border,
          error: MyColors.error,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      textTheme: textTheme,
      dividerColor: colors.border,
      dividerTheme: DividerThemeData(color: colors.border, thickness: 1),
      iconTheme: IconThemeData(color: colors.textPrimary, size: ASizes.iconMd),
      elevatedButtonTheme: AButtonThemes.elevated(),
      outlinedButtonTheme: AButtonThemes.outlined(
        colors.border,
        colors.textPrimary,
      ),
      textButtonTheme: AButtonThemes.text(colors.textPrimary),
      inputDecorationTheme: AInputDecorationTheme.build(colors),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colors.textPrimary,
          borderRadius: BorderRadius.circular(ASizes.radiusSm),
        ),
        textStyle: textTheme.bodySmall?.copyWith(color: colors.background),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ASizes.radiusLg),
        ),
      ),
      drawerTheme: DrawerThemeData(backgroundColor: colors.surface),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.background,
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(
          MyColors.primary.withValues(alpha: 0.5),
        ),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(6),
      ),
      extensions: [colors],
    );
  }
}
