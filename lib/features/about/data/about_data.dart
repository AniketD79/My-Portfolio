import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../models/highlight_model.dart';

class AboutData {
  AboutData._();

  static const List<String> paragraphs = [
    'I’m a Mobile Application Developer with 2+ years of professional experience '
        'building and maintaining production-grade cross-platform applications '
        'using Flutter and Dart.',
    'My work focuses on healthcare technology, IoT integrations and wearable '
        'devices — apps that talk to fall detection sensors, sleep monitoring '
        'systems, blood pressure monitors, pulse oximeters, smartwatches and '
        'home safety sensors (contact, motion, water leakage and temperature).',
    'I take ownership across the whole lifecycle: architecture, feature '
        'development, third-party SDK integration, REST API communication, '
        'debugging, deployment, maintenance and production support. I also plan '
        'project schedules and analyse manpower and effort so we hit target '
        'dates — and I bring suggestions and ideas to customers proactively, '
        'rather than only implementing requirements. I’ve worked directly with '
        'international clients, including an onsite assignment in Hong Kong.',
    'Alongside mobile, I’m expanding into backend engineering with Java, Spring '
        'Boot, Hibernate and RESTful APIs. I enjoy solving real-world problems, '
        'especially where software meets connected hardware.',
  ];

  static const List<StatModel> stats = [
    StatModel(value: '2+', caption: 'Years of professional experience'),
    StatModel(value: '9+', caption: 'Device types integrated'),
    StatModel(value: '2', caption: 'Awards — Young Achiever & Client Choice'),
    StatModel(value: '1', caption: 'International onsite engagement'),
  ];

  static const List<HighlightModel> highlights = [
    HighlightModel(
      icon: Icons.flutter_dash_rounded,
      label: 'Primary specialization',
      value: 'Flutter application development',
      color: MyColors.accent,
    ),
    HighlightModel(
      icon: Icons.devices_rounded,
      label: 'Platforms',
      value: 'Android and iOS',
      color: MyColors.primary,
    ),
    HighlightModel(
      icon: Icons.health_and_safety_rounded,
      label: 'Industry exposure',
      value: 'Healthcare, IoT, wearable technology',
      color: MyColors.secondary,
    ),
    HighlightModel(
      icon: Icons.bluetooth_rounded,
      label: 'Device connectivity',
      value: 'Bluetooth Low Energy (BLE), Wi-Fi',
      color: MyColors.info,
    ),
    HighlightModel(
      icon: Icons.code_rounded,
      label: 'Native integrations',
      value: 'Android Kotlin/Java & iOS Swift SDKs',
      color: MyColors.warm,
    ),
    HighlightModel(
      icon: Icons.event_available_rounded,
      label: 'Project delivery',
      value: 'Scheduling, manpower analysis, on-time delivery',
      color: MyColors.success,
    ),
    HighlightModel(
      icon: Icons.public_rounded,
      label: 'Client collaboration',
      value: 'International client, Hong Kong',
      color: MyColors.success,
    ),
    HighlightModel(
      icon: Icons.dns_rounded,
      label: 'Backend learning',
      value: 'Java, Spring Boot, Hibernate',
      color: MyColors.primary,
    ),
    HighlightModel(
      icon: Icons.location_on_rounded,
      label: 'Location',
      value: 'Pune, Maharashtra, India',
      color: MyColors.error,
    ),
  ];
}
