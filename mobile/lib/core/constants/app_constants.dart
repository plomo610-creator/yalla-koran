class AppConstants {
  static const String appName = 'Yalla Koran';
  static const String appVersion = '1.0.1';

  // Override via --dart-define=API_BASE_URL=https://api.yallakoran.app
  // Or update dynamically from the Settings screen in-app.
  static const String defaultApiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  // Google AdMob official TEST IDs (replace with your real AdMob IDs before Play Store launch)
  static const String admobTestBannerId = 'ca-app-pub-3940256099942544/6300978111';
  static const String supportEmail = 'support@yallakoran.app';
  static const String privacyUrl = 'https://yallakoran.app/privacy';

  static const int freeFavoriteLimit = 10;
}
