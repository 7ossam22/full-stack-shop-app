/// App-wide settings, chosen when the app is started:
///
///   flutter run --dart-define=USE_STUB=false --dart-define=API_URL=http://localhost:3000/api/
///
/// On the Android emulator your laptop is 10.0.2.2, not localhost.
class Env {
  Env._();

  static const String kAppName = 'Shop';
  static const String kCurrency = 'EGP';

  /// true: the stub's sample catalogue. false: your Express API (the providers).
  static const bool useStub = bool.fromEnvironment(
    'USE_STUB',
    defaultValue: true,
  );

  /// Where the Express API lives.
  static const String baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:3000/api/',
  );
}
