class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://api.kinderconnect.example.com';

  // ---- Auth
  static const String register = '/api/register/';
  static const String login = '/api/login/';

  // ---- Auth
  static const String createChild = '/api/child/create/';

  // ---- Dashboard
  static String childDashboard(String childId) =>
      '/api/child/$childId/dashboard/';

}
