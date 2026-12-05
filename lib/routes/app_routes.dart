class AppRoutes {
  AppRoutes._();

  // Onboarding
  static const String splash = '/';
  static const String welcome = '/onboarding/welcome';

  static const String tourDetection = '/onboarding/tour/detection';
  static const String tourAnalysis = '/onboarding/tour/analysis';
  static const String tourStatistics = '/onboarding/tour/statistics';
  static const String tourAdvice = '/onboarding/tour/advice';

  // Device setup
  static const String deviceReady = '/device/ready';
  static const String deviceSelect = '/device/select';
  static const String deviceConnecting = '/device/connecting';
  static const String deviceSuccess = '/device/success';
  static const String deviceFailed = '/device/failed';
  static const String deviceSetupLater = '/device/setup-later';

  // Main application
  static const String home = '/home';
  static const String homeSession = '/home/session';

  static const String detection = '/home/detection';
  static const String analysis = '/home/analysis';
  static const String statistics = '/home/statistics';
  static const String advice = '/home/advice';
}
