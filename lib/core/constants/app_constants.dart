class AppConstants {
  // App Info
  static const String appName = 'Mini Bucket';
  static const String appVersion = '1.0.0';

  // Hive Box Names
  static const String bucketBoxName = 'bucketBox';
  static const String gratitudeBoxName = 'gratitudeBox';
  static const String wheelBoxName = 'wheelBox';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // Jar Animation Constants
  static const double jarMaxRotation = 0.1;
  static const double jarWidth = 200.0;
  static const double jarHeight = 280.0;
  static const int maxVisibleNotes = 20;
  
  // Responsive Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  // Performance
  static const int listCacheExtent = 500;
  static const bool enableMemoryCache = true;
}