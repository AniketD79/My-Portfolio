import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Standard wrapper for every page section: constrains the width, applies
/// responsive padding and optionally a tinted background.
class SectionWrapper extends StatelessWidget {
  const SectionWrapper({
    super.key,
    required this.child,
    this.tinted = false,
    this.verticalPadding,
  });

  final Widget child;

  /// Use the surface colour instead of the page background (alternating rows).
  final bool tinted;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: tinted ? context.appColors.surface : null,
      padding: EdgeInsets.symmetric(
        horizontal: context.horizontalPadding,
        vertical: verticalPadding ?? context.sectionVerticalPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: ASizes.maxContentWidth),
          child: child,
        ),
      ),
    );
  }
}
