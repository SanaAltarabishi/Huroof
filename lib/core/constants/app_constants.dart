class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'huroofi';
  static const String appVersion = '1.0.0';

  // Supported Age Range
  static const int minChildAge = 4;
  static const int maxChildAge = 8;

  // Session
  static const int sessionDurationMinutes = 15;
  static const int maxDailySessionsPerChild = 3;

  // Game Settings
  static const int matchingGameMaxPairs = 4;
  static const double tracingCompletionThreshold = 0.85;
  static const int tracingTolerancePx = 30;

  // Rewards
  static const int pointsPerCorrectAnswer = 10;
  static const int pointsPerCompletedSession = 50;
  static const int starsThresholdGold = 100;
  static const int starsThresholdSilver = 60;

  // Cache
  static const int cacheMaxAge = 7; // days
  static const String cacheBoxName = 'huroofi_cache';

  // Secure Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String activeChildIdKey = 'active_child_id';
}
