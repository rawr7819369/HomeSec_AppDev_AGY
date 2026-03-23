import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform, kIsWeb;

/// Firebase configuration for the HomeSec project.
/// Generated from Firebase MCP SDK config — project: homesec-app
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCizrx1eZq9sF-EPkoWAY7h14kiLJneW7o',
    appId: '1:331991088032:web:9098b2e4754fbd1dfa42c5',
    messagingSenderId: '331991088032',
    projectId: 'homesec-app',
    authDomain: 'homesec-app.firebaseapp.com',
    databaseURL: 'https://homesec-app-default-rtdb.firebaseio.com',
    storageBucket: 'homesec-app.firebasestorage.app',
  );

  // TODO: Add Android config after running `flutterfire configure` on Android
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCizrx1eZq9sF-EPkoWAY7h14kiLJneW7o',
    appId: '1:331991088032:web:9098b2e4754fbd1dfa42c5',
    messagingSenderId: '331991088032',
    projectId: 'homesec-app',
    databaseURL: 'https://homesec-app-default-rtdb.firebaseio.com',
    storageBucket: 'homesec-app.firebasestorage.app',
  );

  // TODO: Add iOS config after running `flutterfire configure` on iOS
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCizrx1eZq9sF-EPkoWAY7h14kiLJneW7o',
    appId: '1:331991088032:web:9098b2e4754fbd1dfa42c5',
    messagingSenderId: '331991088032',
    projectId: 'homesec-app',
    databaseURL: 'https://homesec-app-default-rtdb.firebaseio.com',
    storageBucket: 'homesec-app.firebasestorage.app',
    iosBundleId: 'com.homesec.homesec',
  );
}
