import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../controller/theme_controller.dart';
import 'circle_icon_button.dart';

/// Sun / moon toggle bound to [ThemeController].
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeController.instance;
    return Obx(
      () => CircleIconButton(
        tooltip: MyTexts.toggleTheme,
        onPressed: controller.toggle,
        icon: AnimatedSwitcher(
          duration: ASizes.animMedium,
          transitionBuilder: (child, anim) => RotationTransition(
            turns: Tween(begin: 0.6, end: 1.0).animate(anim),
            child: FadeTransition(opacity: anim, child: child),
          ),
          child: Icon(
            controller.isDark
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            key: ValueKey(controller.isDark),
          ),
        ),
      ),
    );
  }
}
