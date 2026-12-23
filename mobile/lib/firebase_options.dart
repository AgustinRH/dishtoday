import 'package:firebase_core/firebase_core.dart';

/// Firebase web options.
///
/// Production builds inject the public web config with `--dart-define`.
/// The web API key is public by design; restrict it by domain in Google Cloud.
/// Placeholders keep `flutter analyze` working when no defines are passed.
class DefaultFirebaseOptions {
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: String.fromEnvironment(
      'FIREBASE_API_KEY',
      defaultValue: 'YOUR_WEB_API_KEY',
    ),
    authDomain: String.fromEnvironment(
      'FIREBASE_AUTH_DOMAIN',
      defaultValue: 'YOUR_PROJECT.firebaseapp.com',
    ),
    projectId: String.fromEnvironment(
      'FIREBASE_PROJECT_ID',
      defaultValue: 'YOUR_PROJECT',
    ),
    storageBucket: String.fromEnvironment(
      'FIREBASE_STORAGE_BUCKET',
      defaultValue: 'YOUR_PROJECT.appspot.com',
    ),
    messagingSenderId: String.fromEnvironment(
      'FIREBASE_MESSAGING_SENDER_ID',
      defaultValue: 'YOUR_SENDER_ID',
    ),
    appId: String.fromEnvironment(
      'FIREBASE_APP_ID',
      defaultValue: 'YOUR_APP_ID',
    ),
    measurementId: String.fromEnvironment(
      'FIREBASE_MEASUREMENT_ID',
      defaultValue: 'YOUR_MEASUREMENT_ID',
    ),
  );
}
