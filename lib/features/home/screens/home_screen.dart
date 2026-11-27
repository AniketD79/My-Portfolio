import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/buttons/circle_icon_button.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../about/screens/about_section.dart';
import '../../achievements/screens/achievements_section.dart';
import '../../contact/screens/contact_section.dart';
import '../../education/screens/education_section.dart';
import '../../experience/screens/experience_section.dart';
import '../../hero/screens/hero_section.dart';
import '../../learning/screens/learning_section.dart';
import '../../projects/screens/projects_section.dart';
import '../../skills/screens/skills_section.dart';
import '../controller/navigation_controller.dart';
import 'widgets/footer.dart';
import 'widgets/mobile_drawer.dart';
import 'widgets/nav_bar.dart';

/// Single-page portfolio: every section stacked in one scroll view.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Map<PortfolioSection, Widget> _sections = {
    PortfolioSection.home: HeroSection(),
    PortfolioSection.about: AboutSection(),
    PortfolioSection.experience: ExperienceSection(),
    PortfolioSection.projects: ProjectsSection(),
    PortfolioSection.skills: SkillsSection(),
    PortfolioSection.achievements: AchievementsSection(),
    PortfolioSection.education: EducationSection(),
    PortfolioSection.learning: LearningSection(),
    PortfolioSection.contact: ContactSection(),
  };

  @override
  Widget build(BuildContext context) {
    final nav = NavigationController.instance;

    return Scaffold(
      endDrawer: const MobileDrawer(),
      body: Stack(
        children: [
          Scrollbar(
            controller: nav.scrollController,
            child: SingleChildScrollView(
              controller: nav.scrollController,
              child: Column(
                children: [
                  for (final entry in _sections.entries)
                    KeyedSubtree(
                      key: nav.keyFor(entry.key),
                      child: entry.value,
                    ),
                  const Footer(),
                ],
              ),
            ),
          ),
          const Positioned(top: 0, left: 0, right: 0, child: NavBar()),
          Positioned(
            right: ASizes.lg,
            bottom: ASizes.lg,
            child: Obx(
              () => AnimatedScale(
                scale: nav.showBackToTop.value ? 1 : 0,
                duration: ASizes.animFast,
                child: CircleIconButton(
                  tooltip: MyTexts.backToTop,
                  size: 48,
                  icon: const Icon(Icons.arrow_upward_rounded),
                  onPressed: nav.scrollToTop,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
