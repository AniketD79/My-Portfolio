import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/image_strings.dart';
import '../models/project_model.dart';

class ProjectsData {
  ProjectsData._();

  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'healthcare-iot',
      title: 'Healthcare IoT Monitoring App',
      category: 'Healthcare • IoT • Wearables',
      role: 'Flutter Mobile Application Developer',
      type: ProjectType.professional,
      image: MyImages.healthcareIot,
      icon: Icons.monitor_heart_rounded,
      accent: MyColors.secondary,
      summary:
          'Mobile ecosystem connecting IoT medical & monitoring devices so users '
          'and caregivers can follow health data in one place.',
      description:
          'A healthcare-focused mobile application ecosystem designed to connect '
          'with IoT-enabled medical and monitoring devices, allowing users and '
          'caregivers to access health-related information and monitoring data.',
      contributions: [
        'Integrated fall detection devices to support elderly safety monitoring.',
        'Worked with sleep monitoring sensors and health monitoring devices.',
        'Integrated blood pressure monitors and pulse oximeters.',
        'Implemented Bluetooth Low Energy and Wi-Fi communication workflows.',
        'Integrated third-party Android and iOS SDKs into Flutter applications.',
        'Used Flutter Platform Channels (MethodChannel & EventChannel) to talk to native code.',
        'Implemented device pairing, connection management and data handling.',
        'Integrated REST APIs for backend communication.',
        'Debugged device connectivity and integration issues.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'BLE',
        'Wi-Fi',
        'Kotlin',
        'Swift',
        'REST APIs',
        'Firebase',
        'Native SDKs',
      ],
      note:
          'Goes well beyond conventional UI work — hardware, native SDKs, device '
          'communication and healthcare technology.',
    ),
    ProjectModel(
      id: 'elderly-care-iot',
      title: 'Elderly Care IoT Healthcare App',
      category: 'Healthcare • Elderly Care • IoT',
      role: 'Flutter Mobile Application Developer',
      type: ProjectType.professional,
      image: MyImages.elderlyCareIot,
      icon: Icons.elderly_rounded,
      accent: MyColors.primary,
      summary:
          'Elderly-care app connecting fall-detection, contact, motion, water '
          'leakage and temperature sensors, with a bilingual (English / '
          'Traditional Chinese) UI.',
      description:
          'A healthcare-oriented mobile application for elderly care, built '
          'around connected health-monitoring devices, home safety sensors and '
          'caregiver workflows. Integrates fall-detection, contact (door/window), '
          'motion, water leakage and temperature sensors, and includes a '
          'complete sensor pairing workflow: device identification, backend '
          'registration, online-status handling and failure cleanup.',
      contributions: [
        'Flutter application development and maintenance.',
        'UAT and production flavor management.',
        'English and Traditional Chinese localization.',
        'Integration with healthcare device workflows.',
        'Fall detection sensor pairing and onboarding.',
        'Integrated contact (door/window), motion, water leakage and temperature sensors.',
        'Sensor status, alerts and readings surfaced for users and caregivers.',
        'Device identification, backend registration, online status and failure cleanup.',
        'Backend communication and device-related API workflows.',
        'Android and iOS release management.',
        'Production troubleshooting and application maintenance.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'GetX',
        'BLE',
        'Wi-Fi',
        'REST APIs',
        'Firebase',
        'Kotlin',
        'Swift',
      ],
      keyFeatures: [
        'Fall detection sensors',
        'Contact sensors',
        'Motion sensors',
        'Water leakage sensors',
        'Temperature sensors',
        'Device pairing & onboarding',
        'English / Traditional Chinese',
      ],
      note:
          'Shows ownership of complex, multi-step integration workflows — not just screens.',
    ),
    ProjectModel(
      id: 'membership',
      title: 'Membership & Community Activities',
      category: 'Membership • Community • Healthcare',
      role: 'Flutter Mobile Application Developer',
      type: ProjectType.professional,
      image: MyImages.membership,
      icon: Icons.groups_rounded,
      accent: MyColors.warm,
      summary:
          'Role-based platform for members, caregivers and care recipients, with '
          'community campaigns and OCR-powered health documents.',
      description:
          'A membership management application for members, caregivers, care '
          'recipients and community activities. Functionality adapts to each user '
          'role, and organisations can manage members and publish community '
          'campaigns and activities.',
      contributions: [
        'Developed member management functionality.',
        'Implemented role-based experiences for different user types.',
        'Worked on caregiver and cared-for user management.',
        'Implemented campaign and community activity publishing.',
        'Integrated OCR to extract information from health documents and reports.',
        'Worked on health assessment functionality.',
        'Integrated backend APIs and handled application data.',
        'Developed and maintained features across Android and iOS.',
      ],
      keyFeatures: [
        'Member management',
        'Caregiver & care-recipient management',
        'Role-based access',
        'Community campaign publishing',
        'OCR document extraction',
        'Health assessment workflows',
      ],
      technologies: ['Flutter', 'Dart', 'GetX', 'REST APIs', 'OCR', 'Firebase'],
    ),
    ProjectModel(
      id: 'wearable',
      title: 'Wearable & Smartwatch Integration',
      category: 'Wearable Tech • IoT • Integration case study',
      role: 'Flutter Developer',
      type: ProjectType.professional,
      image: MyImages.wearable,
      icon: Icons.watch_rounded,
      accent: MyColors.accent,
      summary:
          'Integration of smartwatches and fitness bands via a vendor '
          'smartwatch & fitness SDK, bridging native code into Flutter.',
      description:
          'Integration of wearable devices and fitness bands into Flutter '
          'applications to establish device connectivity and enable communication '
          'between wearable hardware and the mobile app. Delivered as part of a '
          'larger healthcare application.',
      contributions: [
        'Integrated a smartwatch & fitness band SDK into Flutter applications.',
        'Worked with smartwatch and fitness band connectivity.',
        'Integrated vendor-provided native functionality.',
        'Connected native Android and iOS implementations with Flutter.',
        'Handled device communication and integration troubleshooting.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'Smartwatch & Fitness SDK',
        'BLE',
        'Kotlin',
        'Swift',
      ],
    ),
    ProjectModel(
      id: 'spring-boot',
      title: 'Spring Boot REST API Projects',
      category: 'Backend • Personal learning',
      role: 'Self-directed learning',
      type: ProjectType.learning,
      image: MyImages.springBoot,
      icon: Icons.dns_rounded,
      accent: MyColors.success,
      summary:
          'Practice REST APIs (employee, user and product CRUD) to build backend '
          'fundamentals with Spring Boot, JPA and MySQL.',
      description:
          'Personal backend practice projects built while learning Java and Spring '
          'Boot — covering employee, user and product CRUD services. These are '
          'learning projects, not production work.',
      contributions: [
        'REST API development with CRUD operations.',
        'Entity, repository and service layers.',
        'JPA & Hibernate, entity relationships and embedded objects.',
        'Derived query methods.',
        '@RequestBody, ResponseEntity and HTTP status handling.',
        'MySQL integration.',
      ],
      technologies: [
        'Java',
        'Spring Boot',
        'Spring Data JPA',
        'Hibernate',
        'MySQL',
        'Maven',
      ],
    ),
  ];
}
