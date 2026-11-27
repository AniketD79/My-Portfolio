import 'package:get/get.dart';

import '../commons/controller/theme_controller.dart';
import '../features/contact/controller/contact_controller.dart';
import '../features/home/controller/navigation_controller.dart';
import '../features/projects/controller/projects_controller.dart';

/// Registers every controller used by the app.
class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController(), permanent: true);
    Get.put(NavigationController(), permanent: true);
    Get.put(ProjectsController(), permanent: true);
    Get.put(ContactController(), permanent: true);
  }
}
