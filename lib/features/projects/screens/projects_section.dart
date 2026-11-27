import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/animations/fade_in_on_scroll.dart';
import '../../../commons/widgets/layout/responsive_grid.dart';
import '../../../commons/widgets/layout/section_wrapper.dart';
import '../../../commons/widgets/texts/section_heading.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../controller/projects_controller.dart';
import 'widgets/project_card.dart';
import 'widgets/project_filter_tabs.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProjectsController.instance;

    return SectionWrapper(
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: MyTexts.projectsEyebrow,
            title: MyTexts.projectsTitle,
            subtitle: MyTexts.projectsSubtitle,
          ),
          const ProjectFilterTabs(),
          const SizedBox(height: ASizes.xl),
          Obx(
            () => AnimatedSwitcher(
              duration: ASizes.animMedium,
              child: ResponsiveGrid(
                key: ValueKey(controller.filter.value),
                desktopColumns: 3,
                tabletColumns: 2,
                children: [
                  for (var i = 0; i < controller.projects.length; i++)
                    FadeInOnScroll(
                      delay: Duration(milliseconds: 80 * (i % 3)),
                      child: ProjectCard(project: controller.projects[i]),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
