import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../misc/hover_builder.dart';

/// Base card used by every section. Lifts and glows on hover.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(ASizes.lg),
    this.onTap,
    this.hoverable = true,
    this.accentColor = MyColors.primary,
    this.clip = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool hoverable;

  /// Colour of the border/glow on hover.
  final Color accentColor;

  /// Clip children to the rounded corners (needed for cover images).
  final bool clip;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final radius = BorderRadius.circular(ASizes.radiusLg);

    return HoverBuilder(
      cursor: onTap != null ? SystemMouseCursors.click : null,
      builder: (context, hovered) {
        final active = hoverable && hovered;
        return AnimatedContainer(
          duration: ASizes.animFast,
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, active ? -4 : 0, 0),
          decoration: BoxDecoration(
            color: colors.card,
            borderRadius: radius,
            border: Border.all(
              color: active
                  ? accentColor.withValues(alpha: 0.6)
                  : colors.border,
            ),
            boxShadow: [
              BoxShadow(
                color: active
                    ? accentColor.withValues(
                        alpha: context.isDark ? 0.22 : 0.16,
                      )
                    : MyColors.black.withValues(
                        alpha: context.isDark ? 0.15 : 0.04,
                      ),
                blurRadius: active ? 32 : 18,
                offset: Offset(0, active ? 14 : 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: clip ? radius : BorderRadius.zero,
            child: Material(
              color: MyColors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: Padding(padding: padding, child: child),
              ),
            ),
          ),
        );
      },
    );
  }
}
