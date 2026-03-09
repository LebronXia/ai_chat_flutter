/// 应用全局常量
class AppConstants {
  AppConstants._();

  static const String appName = 'AI Chat';
  static const String appVersion = '1.0.0';

  static const int maxMessageLength = 2000;
  static const int messagePageSize = 20;

  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 30);
}
