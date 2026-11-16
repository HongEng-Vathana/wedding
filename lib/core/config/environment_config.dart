class EnvironmentConfig {
  const EnvironmentConfig({
    required this.apiType,
    required this.baseUrl,
    required this.logoUrl,
  });

  final String apiType;
  final String baseUrl;
  final String logoUrl;

  static const test = EnvironmentConfig(
    apiType: 'api',
    baseUrl: 'http://10.0.2.2:3000',
    logoUrl: 'https://cdn.simpaz.com/identity/',
  );

  static const production = EnvironmentConfig(
    apiType: 'api',
    baseUrl: 'https://api.example.com', // change to your real server
    logoUrl: 'https://cdn.simpaz.com/identity/',
  );

  /// Switch with: flutter run --dart-define=ENV=prod
  static EnvironmentConfig get current {
    const env = String.fromEnvironment('ENV', defaultValue: 'test');
    return env == 'prod' ? production : test;
  }
}
