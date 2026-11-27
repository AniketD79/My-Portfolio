import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../commons/widgets/buttons/app_button.dart';
import '../../../../commons/widgets/buttons/social_links_row.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../controller/navigation_controller.dart';
import 'brand_logo.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = NavigationController.instance;

    void go(PortfolioSection section) {
      Navigator.of(context).pop();
      Future.delayed(
        const Duration(milliseconds: 250),
        () => nav.scrollTo(section),
      );
    }

    return Drawer(
      width: 300,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(ASizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandLogo(),
              const SizedBox(height: ASizes.xl),
              Expanded(
                child: Obx(
                  () => ListView(
                    children: [
                      for (final section in PortfolioSection.navItems)
                        _DrawerItem(
                          label: section.label,
                          active: nav.activeSection.value == section,
                          onTap: () => go(section),
                        ),
                    ],
                  ),
                ),
              ),
              AppButton.primary(
                label: MyTexts.hireMe,
                icon: Icons.send_rounded,
                expand: true,
                onPressed: () => go(PortfolioSection.contact),
              ),
              const SizedBox(height: ASizes.lg),
              const SocialLinksRow(showPhone: true),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ASizes.xs),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ASizes.radiusMd),
        ),
        tileColor: active ? MyColors.primary.withValues(alpha: 0.12) : null,
        title: Text(
          label,
          style: context.text.titleMedium?.copyWith(
            color: active ? MyColors.primary : null,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: active ? MyColors.primary : context.appColors.textSecondary,
        ),
      ),
    );
  }
}
