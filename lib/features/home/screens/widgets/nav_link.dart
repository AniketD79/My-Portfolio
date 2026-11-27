import 'package:flutter/material.dart';

import '../../../../commons/widgets/misc/hover_builder.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';

/// Text link in the desktop nav bar with an animated underline.
class NavLink extends StatelessWidget {
  const NavLink({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return HoverBuilder(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) {
        final highlighted = isActive || hovered;
        return GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: ASizes.animFast,
                  style: context.text.titleSmall!.copyWith(
                    color: highlighted
                        ? colors.textPrimary
                        : colors.textSecondary,
                  ),
                  child: Text(label),
                ),
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: ASizes.animFast,
                  height: 2,
                  width: isActive ? 18 : (hovered ? 10 : 0),
                  decoration: BoxDecoration(
                    gradient: MyColors.brandGradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
