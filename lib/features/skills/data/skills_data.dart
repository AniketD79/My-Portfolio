import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../models/skill_category_model.dart';

class SkillsData {
  SkillsData._();

  static const _pro = SkillLevel.professional;
  static const _expanding = SkillLevel.expanding;
  static const _exploring = SkillLevel.exploring;

  static const List<SkillCategoryModel> categories = [
    SkillCategoryModel(
      title: 'Mobile Development',
      icon: Icons.phone_android_rounded,
      color: MyColors.accent,
      skills: [
        SkillModel('Flutter', _pro),
        SkillModel('Dart', _pro),
        SkillModel('Android', _pro),
        SkillModel('iOS', _pro),
        SkillModel('GetX', _pro),
        SkillModel('Provider', _pro),
        SkillModel('Responsive UI', _pro),
        SkillModel('Localization', _pro),
        SkillModel('Google Maps', _pro),
        SkillModel('Geolocation & Geocoding', _pro),
      ],
    ),
    SkillCategoryModel(
      title: 'Native & Device Integration',
      icon: Icons.bluetooth_searching_rounded,
      color: MyColors.secondary,
      skills: [
        SkillModel('Kotlin (integration)', _pro),
        SkillModel('Swift (integration)', _pro),
        SkillModel('Platform Channels', _pro),
        SkillModel('MethodChannel', _pro),
        SkillModel('EventChannel', _pro),
        SkillModel('BLE', _pro),
        SkillModel('Wi-Fi', _pro),
        SkillModel('Smartwatch & Fitness SDKs', _pro),
        SkillModel('Native SDK Integration', _pro),
      ],
    ),
    SkillCategoryModel(
      title: 'Backend & APIs',
      icon: Icons.storage_rounded,
      color: MyColors.primary,
      skills: [
        SkillModel('REST APIs', _pro),
        SkillModel('JSON', _pro),
        SkillModel('Java', _expanding),
        SkillModel('Spring Framework', _expanding),
        SkillModel('Spring Boot', _expanding),
        SkillModel('Hibernate', _expanding),
        SkillModel('JPA', _expanding),
        SkillModel('MySQL', _expanding),
        SkillModel('Python', _exploring),
        SkillModel('FastAPI', _exploring),
      ],
    ),
    SkillCategoryModel(
      title: 'Cloud & App Services',
      icon: Icons.cloud_rounded,
      color: MyColors.warm,
      skills: [
        SkillModel('Firebase', _pro),
        SkillModel('FCM', _pro),
        SkillModel('Push Notifications', _pro),
        SkillModel('Local Database', _pro),
        SkillModel('Offline Storage', _pro),
      ],
    ),
    SkillCategoryModel(
      title: 'Tools, Release & Support',
      icon: Icons.handyman_rounded,
      color: MyColors.info,
      skills: [
        SkillModel('Git', _pro),
        SkillModel('GitHub', _pro),
        SkillModel('VS Code', _pro),
        SkillModel('Android Studio', _pro),
        SkillModel('Xcode', _pro),
        SkillModel('Postman', _pro),
        SkillModel('Gradle', _pro),
        SkillModel('Debugging', _pro),
        SkillModel('Performance Optimization', _pro),
        SkillModel('App Deployment', _pro),
        SkillModel('Production Support', _pro),
        SkillModel('Maven', _expanding),
        SkillModel('MySQL Workbench', _expanding),
      ],
    ),
    SkillCategoryModel(
      title: 'Project Management & Delivery',
      icon: Icons.event_available_rounded,
      color: MyColors.success,
      skills: [
        SkillModel('Project Planning', _pro),
        SkillModel('Schedule Management', _pro),
        SkillModel('Manpower Analysis', _pro),
        SkillModel('Effort Estimation', _pro),
        SkillModel('Requirement Analysis', _pro),
        SkillModel('Client Communication', _pro),
        SkillModel('Proactive Solutioning', _pro),
      ],
    ),
  ];
}
