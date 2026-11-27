import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../misc/hover_builder.dart';

/// Round bordered icon button with tooltip — used for socials, theme toggle,
/// back-to-top, etc.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 44,
    this.iconSize = ASizes.iconMd - 2,
  });

  /// Any widget (Icon or FaIcon) so both Material and FontAwesome work.
  final Widget icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Tooltip(
      message: tooltip,
      child: HoverBuilder(
        cursor: SystemMouseCursors.click,
        builder: (context, hovered) => GestureDetector(
          onTap: onPressed,
          child: AnimatedContainer(
            duration: ASizes.animFast,
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hovered
                  ? MyColors.primary.withValues(alpha: 0.12)
                  : colors.card,
              border: Border.all(
                color: hovered ? MyColors.primary : colors.border,
              ),
            ),
            child: Center(
              child: IconTheme(
                data: IconThemeData(
                  size: iconSize,
                  color: hovered ? MyColors.primary : colors.textPrimary,
                ),
                child: icon,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
