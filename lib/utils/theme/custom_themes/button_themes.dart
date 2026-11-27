import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class AButtonThemes {
  AButtonThemes._();

  static final _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(ASizes.buttonRadius),
  );

  static final _textStyle = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static const _padding = EdgeInsets.symmetric(
    horizontal: ASizes.lg,
    vertical: ASizes.md + 2,
  );

  static ElevatedButtonThemeData elevated() => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: MyColors.primary,
      foregroundColor: MyColors.white,
      disabledBackgroundColor: MyColors.primary.withValues(alpha: 0.5),
      padding: _padding,
      textStyle: _textStyle,
      shape: _shape,
    ),
  );

  static OutlinedButtonThemeData outlined(Color border, Color foreground) =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: foreground,
          side: BorderSide(color: border, width: 1.4),
          padding: _padding,
          textStyle: _textStyle,
          shape: _shape,
        ),
      );

  static TextButtonThemeData text(Color foreground) => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: foreground,
      textStyle: _textStyle,
      shape: _shape,
    ),
  );
}
