import '../models/experience_model.dart';

class ExperienceData {
  ExperienceData._();

  static const List<ExperienceModel> experiences = [
    ExperienceModel(
      company: 'Zeta-V Technology Solutions Ltd.',
      role: 'Mobile Application Developer',
      period: 'June 2024 – Present',
      location: 'Pune, India',
      isCurrent: true,
      responsibilities: [
        'Independently handled multiple Flutter application projects.',
        'Developed and maintained cross-platform Android and iOS applications.',
        'Integrated healthcare IoT devices using BLE, Wi-Fi and vendor-specific native SDKs.',
        'Implemented native Android and iOS integrations through Flutter Platform Channels.',
        'Integrated REST APIs and handled backend communication.',
        'Implemented Firebase services and push notifications.',
        'Worked with local databases and offline data handling.',
        'Implemented multilingual support, including English and Traditional Chinese.',
        'Managed debugging, issue resolution, production maintenance and app releases.',
        'Coordinated directly with overseas clients to understand requirements and deliver solutions.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'GetX',
        'BLE',
        'Wi-Fi',
        'Kotlin',
        'Swift',
        'Platform Channels',
        'REST APIs',
        'Firebase',
        'FCM',
        'Localization',
      ],
      delivery: [
        'Planned project schedules and broke requirements into milestones with target dates.',
        'Performed manpower and effort analysis to estimate timelines and allocate work.',
        'Tracked progress against the schedule and adjusted plans early to hit target delivery dates.',
        'Kept clients updated on progress, scope and timelines throughout delivery.',
        'Proactively proposed suggestions, improvements and ideas to customers beyond the stated requirements.',
      ],
      engagement: EngagementModel(
        title: 'Hong Kong onsite client collaboration',
        subtitle: '~7 days onsite with an international client',
        points: [
          'Direct communication with client stakeholders.',
          'Understanding business requirements.',
          'Participating in technical discussions.',
          'Coordinating application development and implementation.',
          'Delivering solutions for real-world production requirements.',
        ],
        recognition: 'Received a Certificate of Client Choice Appreciation',
      ),
    ),
  ];
}
