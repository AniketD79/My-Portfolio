import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../models/hero_badge_model.dart';

class HeroData {
  HeroData._();

  static const List<HeroBadgeModel> badges = [
    HeroBadgeModel(
      label: '2+ Years Experience',
      icon: Icons.workspace_premium_rounded,
      color: MyColors.warm,
    ),
    HeroBadgeModel(
      label: 'Young Achiever Award',
      icon: Icons.emoji_events_rounded,
      color: MyColors.warning,
    ),
    HeroBadgeModel(
      label: 'Flutter & Dart',
      icon: Icons.flutter_dash_rounded,
      color: MyColors.accent,
    ),
    HeroBadgeModel(
      label: 'Healthcare IoT',
      icon: Icons.monitor_heart_rounded,
      color: MyColors.secondary,
    ),
    HeroBadgeModel(
      label: 'Java & Spring Boot',
      icon: Icons.dns_rounded,
      color: MyColors.primary,
    ),
  ];

  /// Small floating cards around the hero illustration.
  static const List<HeroBadgeModel> floatingCards = [
    HeroBadgeModel(
      label: 'BLE & Wi-Fi devices',
      icon: Icons.bluetooth_connected_rounded,
      color: MyColors.accent,
    ),
    HeroBadgeModel(
      label: 'Android & iOS',
      icon: Icons.phone_iphone_rounded,
      color: MyColors.primary,
    ),
    HeroBadgeModel(
      label: 'Native SDKs',
      icon: Icons.integration_instructions_rounded,
      color: MyColors.secondary,
    ),
  ];
}
