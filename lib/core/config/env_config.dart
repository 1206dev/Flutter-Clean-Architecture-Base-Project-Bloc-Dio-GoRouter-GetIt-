class EnvConfig {
  final String appName;
  final String baseUrl;
  final bool enableLog;

  const EnvConfig({
    required this.appName,
    required this.baseUrl,
    this.enableLog = false,
  });

  static const EnvConfig dev = EnvConfig(
    appName: 'Base Flutter Dev',
    baseUrl: 'https://dev-api.example.com/v1',
    enableLog: true,
  );

  static const EnvConfig staging = EnvConfig(
    appName: 'Base Flutter Staging',
    baseUrl: 'https://staging-api.example.com/v1',
    enableLog: true,
  );

  static const EnvConfig prod = EnvConfig(
    appName: 'Base Flutter',
    baseUrl: 'https://api.example.com/v1',
    enableLog: false,
  );
}
