class ApiEndpoints {
  ApiEndpoints._();

  // ==========================
  // Authentication
  // ==========================

  static const String login = '/auth/login';

  static const String register = '/auth/register';

  static const String forgotPassword =
      '/auth/forgot-password';

  static const String refreshToken =
      '/auth/refresh-token';

  static const String logout = '/auth/logout';

  // ==========================
  // User
  // ==========================

  static const String profile = '/user/profile';

  // ==========================
  // AI
  // ==========================

  static const String aiChat = '/ai/chat';

  static const String aiSummary = '/ai/summary';
}