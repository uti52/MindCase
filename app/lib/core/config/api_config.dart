class ApiConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8000/api',
  );

  // Connection Test
  static const String test = '$baseUrl/test';

  // Authentication
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String profile = '$baseUrl/profile';
  static const String logout = '$baseUrl/logout';

  // Investigation Results
  static const String gameResults = '$baseUrl/game-results';

  // Investigation Statistics
  static const String statistics = '$baseUrl/statistics';

  // Investigation Result Detail
  static String gameResultDetail(int id) {
    return '$gameResults/$id';
  }
}