/// Asset paths. Replace the SVGs under assets/images/projects with real
/// screenshots (PNG/JPG) any time — just update the path here.
class MyImages {
  MyImages._();

  static const String _images = 'assets/images';
  static const String _projects = '$_images/projects';
  static const String _illustrations = '$_images/illustrations';

  // Profile — drop your photo at assets/images/profile.png and set
  // [hasProfilePhoto] to true; otherwise the initials avatar is shown.
  static const String profilePhoto = '$_images/profile.png';
  static const bool hasProfilePhoto = false;

  // Illustrations
  static const String heroIllustration = '$_illustrations/hero_devices.svg';
  static const String hongKong = '$_illustrations/hong_kong.svg';

  // Project covers
  static const String healthcareIot = '$_projects/healthcare_iot.svg';
  static const String membership = '$_projects/membership.svg';
  static const String wearable = '$_projects/wearable.svg';
  static const String elderlyCareIot = '$_projects/elderly_care_iot.svg';
  static const String springBoot = '$_projects/spring_boot.svg';

  // Brand mark
  static const String logo = 'assets/icons/logo.svg';
}
