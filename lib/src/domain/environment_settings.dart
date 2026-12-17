class EnvironmentSettings {
  const EnvironmentSettings({
    this.isProduction = const bool.fromEnvironment('IS_PRODUCTION'),
    this.initialPath = const String.fromEnvironment('INITIAL_PATH'),
    this.firebaseApiKey = const String.fromEnvironment('FIREBASE_API_KEY'),
    this.firebaseProjectId = const String.fromEnvironment(
      'FIREBASE_PROJECT_ID',
      defaultValue: 'calm-feed-6ddf9',
    ),
    this.authEmulatorHost = const String.fromEnvironment(
      'AUTH_EMULATOR_HOST',
    ),
    this.firestoreEmulatorHost = const String.fromEnvironment(
      'FIRESTORE_EMULATOR_HOST',
    ),
    this.usesSandboxAuth = const bool.fromEnvironment('USES_SANDBOX_AUTH'),
    this.isAuthDebugMode = const bool.fromEnvironment('AUTH_DEBUG_MODE'),
    this.usageDays = 30,
  });

  final bool isProduction;

  final String initialPath;

  final String firebaseApiKey;

  final String firebaseProjectId;

  final String authEmulatorHost;

  /// Host and port of the Firestore emulator, such as `127.0.0.1:8080`; empty for the real project.
  final String firestoreEmulatorHost;

  final bool usesSandboxAuth;

  /// Sign-in screens show each failure in full (the call, Firebase's whole answer) and log it.
  final bool isAuthDebugMode;

  /// How many days of usage the charts show.
  final int usageDays;
}
