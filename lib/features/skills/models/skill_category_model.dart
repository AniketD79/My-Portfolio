import 'package:flutter/material.dart';

import '../../../utils/constants/enums.dart';

class SkillModel {
  const SkillModel(this.name, [this.level = SkillLevel.professional]);

  final String name;
  final SkillLevel level;
}

class SkillCategoryModel {
  const SkillCategoryModel({
    required this.title,
    required this.icon,
    required this.color,
    required this.skills,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<SkillModel> skills;
}
