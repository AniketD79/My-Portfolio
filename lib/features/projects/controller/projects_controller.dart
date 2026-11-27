import 'package:get/get.dart';

import '../../../utils/constants/enums.dart';
import '../data/projects_data.dart';
import '../models/project_model.dart';

class ProjectsController extends GetxController {
  static ProjectsController get instance => Get.find();

  final Rx<ProjectFilter> filter = ProjectFilter.all.obs;
  final List<ProjectModel> _all = ProjectsData.projects;

  List<ProjectModel> get projects => switch (filter.value) {
    ProjectFilter.all => _all,
    ProjectFilter.professional =>
      _all.where((p) => p.type == ProjectType.professional).toList(),
    ProjectFilter.learning =>
      _all.where((p) => p.type == ProjectType.learning).toList(),
  };

  int countFor(ProjectFilter f) => switch (f) {
    ProjectFilter.all => _all.length,
    ProjectFilter.professional =>
      _all.where((p) => p.type == ProjectType.professional).length,
    ProjectFilter.learning =>
      _all.where((p) => p.type == ProjectType.learning).length,
  };

  void setFilter(ProjectFilter value) => filter.value = value;
}
