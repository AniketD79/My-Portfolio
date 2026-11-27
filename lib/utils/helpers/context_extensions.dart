import 'package:flutter/material.dart';

import '../constants/sizes.dart';
import '../theme/custom_themes/app_colors_extension.dart';

extension ContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get text => Theme.of(this).textTheme;
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => screenWidth < ASizes.mobileBreakpoint;
  bool get isTablet =>
      screenWidth >= ASizes.mobileBreakpoint &&
      screenWidth < ASizes.tabletBreakpoint;
  bool get isDesktop => screenWidth >= ASizes.tabletBreakpoint;

  /// Pick a value by screen size.
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    if (isDesktop) return desktop;
    if (isTablet) return tablet ?? desktop;
    return mobile;
  }

  double get horizontalPadding =>
      responsive(mobile: 20.0, tablet: 40.0, desktop: 48.0);

  double get sectionVerticalPadding => responsive(
    mobile: ASizes.sectionVerticalMobile,
    desktop: ASizes.sectionVerticalDesktop,
  );
}
