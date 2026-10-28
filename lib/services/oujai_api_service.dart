class OujaiApiConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'OUJAI_API_URL',
    defaultValue: 'http://localhost:8000/api/v1',
  );
  static const String wsUrl = String.fromEnvironment(
    'OUJAI_WS_URL',
    defaultValue: 'ws://localhost:8000/ws/v1/operations',
  );
}
