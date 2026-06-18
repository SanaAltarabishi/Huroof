class ApiConstants {
  ApiConstants._();

  static const String baseUrl = '';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Endpoints — Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // Endpoints — Child
  static const String children = '/children';
  static const String childProgress = '/children/{id}/progress';
  static const String childReport = '/children/{id}/report';

  // Endpoints — Content
  static const String letters = '/content/letters';
  static const String words = '/content/words';
  static const String categories = '/content/categories';

  // Endpoints — Sessions
  static const String sessions = '/sessions';
  static const String sessionComplete = '/sessions/{id}/complete';
}
