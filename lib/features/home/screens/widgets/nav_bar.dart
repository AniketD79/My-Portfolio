import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../commons/widgets/buttons/app_button.dart';
import '../../../../commons/widgets/buttons/circle_icon_button.dart';
import '../../../../commons/widgets/buttons/theme_toggle_button.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../controller/navigation_controller.dart';
import 'brand_logo.dart';
import 'nav_link.dart';

/// Sticky, blurred top navigation. Collapses to a menu button on small screens.
class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = NavigationController.instance;
    final colors = context.appColors;
    final showLinks = context.screenWidth >= 1000;

    return Obx(() {
      final scrolled = nav.isScrolled.value;
      return ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: scrolled ? 14 : 0,
            sigmaY: scrolled ? 14 : 0,
          ),
          child: AnimatedContainer(
            duration: ASizes.animMedium,
            height: ASizes.navBarHeight,
            padding: EdgeInsets.symmetric(
              horizontal: context.horizontalPadding,
            ),
            decoration: BoxDecoration(
              color: scrolled
                  ? colors.background.withValues(alpha: 0.78)
                  : colors.background.withValues(alpha: 0),
              border: Border(
                bottom: BorderSide(
                  color: scrolled
                      ? colors.border
                      : colors.border.withValues(alpha: 0),
                ),
              ),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: ASizes.maxContentWidth,
                ),
                child: Row(
                  children: [
                    BrandLogo(
                      showName: context.screenWidth > 380,
                      onTap: nav.scrollToTop,
                    ),
                    const Spacer(),
                    if (showLinks)
                      for (final section in PortfolioSection.navItems)
                        NavLink(
                          label: section.label,
                          isActive: nav.activeSection.value == section,
                          onTap: () => nav.scrollTo(section),
                        ),
                    const SizedBox(width: ASizes.md),
                    const ThemeToggleButton(),
                    if (showLinks) ...[
                      const SizedBox(width: ASizes.md),
                      AppButton.primary(
                        label: MyTexts.hireMe,
                        icon: Icons.send_rounded,
                        onPressed: () => nav.scrollTo(PortfolioSection.contact),
                      ),
                    ] else ...[
                      const SizedBox(width: ASizes.sm + 2),
                      Builder(
                        builder: (ctx) => CircleIconButton(
                          tooltip: 'Menu',
                          icon: const Icon(Icons.menu_rounded),
                          onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
