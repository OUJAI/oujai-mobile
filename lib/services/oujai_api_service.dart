class OujaiApiConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'OUJAI_API_URL',
    defaultValue: 'http://localhost:8000/api/v1',
  );

  static const String approvedApiBaseUrl = '$apiBaseUrl/approved';
  static const String loginPath = '/approved/auth/token';
  static const String currentUserPath = '/approved/auth/me';
  static const String bedsPath = '/approved/beds';

  /// Legacy WebSocket endpoint; approved MVP-1 currently uses REST polling.
  static const String wsUrl = String.fromEnvironment(
    'OUJAI_WS_URL',
    defaultValue: 'ws://localhost:8000/ws/v1/operations',
  );
}
