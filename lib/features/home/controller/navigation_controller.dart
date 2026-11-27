import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';

/// Owns the page scroll position, the key of every section, and which
/// section is currently in view (for nav highlighting).
class NavigationController extends GetxController {
  static NavigationController get instance => Get.find();

  final ScrollController scrollController = ScrollController();

  final Map<PortfolioSection, GlobalKey> sectionKeys = {
    for (final s in PortfolioSection.values) s: GlobalKey(debugLabel: s.name),
  };

  final Rx<PortfolioSection> activeSection = PortfolioSection.home.obs;
  final RxBool isScrolled = false.obs;
  final RxBool showBackToTop = false.obs;

  GlobalKey keyFor(PortfolioSection section) => sectionKeys[section]!;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = scrollController.offset;
    isScrolled.value = offset > 12;
    showBackToTop.value = offset > 700;
    _updateActiveSection();
  }

  void _updateActiveSection() {
    const threshold = ASizes.navBarHeight + 140;
    var current = PortfolioSection.home;
    for (final section in PortfolioSection.values) {
      final ctx = sectionKeys[section]!.currentContext;
      final box = ctx?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= threshold) current = section;
    }
    // Reaching the very bottom always activates the last section.
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 4) {
      current = PortfolioSection.values.last;
    }
    if (activeSection.value != current) activeSection.value = current;
  }

  Future<void> scrollTo(PortfolioSection section) async {
    final ctx = sectionKeys[section]?.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> scrollToTop() => scrollController.animateTo(
    0,
    duration: const Duration(milliseconds: 750),
    curve: Curves.easeInOutCubic,
  );

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
