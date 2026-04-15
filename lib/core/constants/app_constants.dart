/// Application constants
class AppConstants {
  AppConstants._();

  static const String appName = 'Smart Power Scheduler';
  static const String appVersion = '1.0.0';

  // Timer constraints
  static const int maxHours = 99;
  static const int maxMinutes = 59;
  static const int minHours = 0;
  static const int minMinutes = 0;

  // Notification timing
  static const int notificationBeforeSeconds = 60;
}
