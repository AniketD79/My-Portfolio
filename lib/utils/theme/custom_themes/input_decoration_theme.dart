import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';
import 'app_colors_extension.dart';

class AInputDecorationTheme {
  AInputDecorationTheme._();

  static InputDecorationTheme build(AppColorsExtension c) {
    OutlineInputBorder border(Color color, [double width = 1.2]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(ASizes.radiusMd),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecorationTheme(
      filled: true,
      fillColor: c.background,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: ASizes.md,
        vertical: 18,
      ),
      labelStyle: GoogleFonts.inter(color: c.textSecondary, fontSize: 14),
      floatingLabelStyle: GoogleFonts.inter(
        color: MyColors.primary,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: GoogleFonts.inter(color: c.textSecondary, fontSize: 14),
      prefixIconColor: c.textSecondary,
      errorStyle: GoogleFonts.inter(color: MyColors.error, fontSize: 12),
      border: border(c.border),
      enabledBorder: border(c.border),
      focusedBorder: border(MyColors.primary, 1.6),
      errorBorder: border(MyColors.error),
      focusedErrorBorder: border(MyColors.error, 1.6),
    );
  }
}
