import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../commons/widgets/misc/hover_builder.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../controller/projects_controller.dart';

class ProjectFilterTabs extends StatelessWidget {
  const ProjectFilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProjectsController.instance;
    final colors = context.appColors;

    return Obx(
      () => Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(ASizes.radiusPill),
          border: Border.all(color: colors.border),
        ),
        child: Wrap(
          children: [
            for (final f in ProjectFilter.values)
              _Tab(
                label: '${f.label} (${controller.countFor(f)})',
                selected: controller.filter.value == f,
                onTap: () => controller.setFilter(f),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.click,
      builder: (context, hovered) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: ASizes.animFast,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            gradient: selected ? MyColors.brandGradient : null,
            borderRadius: BorderRadius.circular(ASizes.radiusPill),
          ),
          child: Text(
            label,
            style: context.text.titleSmall?.copyWith(
              color: selected
                  ? MyColors.white
                  : (hovered
                        ? context.appColors.textPrimary
                        : context.appColors.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
