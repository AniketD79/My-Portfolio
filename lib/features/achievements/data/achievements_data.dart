import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../models/achievement_model.dart';

class AchievementsData {
  AchievementsData._();

  static const List<AchievementModel> achievements = [
    // TODO: add who presented the award and the year, if you'd like them shown.
    AchievementModel(
      title: 'Young Achiever Award',
      description:
          'Awarded a trophy recognising my contribution and impact early in my '
          'career.',
      icon: Icons.emoji_events_rounded,
      color: MyColors.warning,
    ),
    AchievementModel(
      title: 'Certificate of Client Choice Appreciation',
      description:
          'Recognition received during my professional engagement with an overseas client.',
      icon: Icons.workspace_premium_rounded,
      color: MyColors.warm,
    ),
    AchievementModel(
      title: 'Proactive, On-Schedule Delivery',
      description:
          'Planning schedules and manpower to hit target dates, and bringing '
          'suggestions and ideas to customers — not just implementing requirements.',
      icon: Icons.event_available_rounded,
      color: MyColors.success,
    ),
    AchievementModel(
      title: 'International Client Collaboration',
      description:
          'Onsite experience in Hong Kong, working directly with international stakeholders.',
      icon: Icons.public_rounded,
      color: MyColors.accent,
    ),
    AchievementModel(
      title: 'End-to-End App Ownership',
      description:
          'Independently handled multiple applications — from development and '
          'integration through deployment and maintenance.',
      icon: Icons.all_inclusive_rounded,
      color: MyColors.primary,
    ),
    AchievementModel(
      title: 'Healthcare IoT Integrations',
      description:
          'Hands-on experience connecting mobile apps with medical monitoring '
          'devices and wearable technology.',
      icon: Icons.monitor_heart_rounded,
      color: MyColors.secondary,
    ),
  ];
}
