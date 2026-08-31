// File generated for MICE Recruit project.
// Web-only configuration (this app is designed to run as a web page,
// accessed via QR code / link — no native Android/iOS build required).

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      default:
        // This app is web-first; other platforms fall back to the web config.
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCfby-NI06OGp_ZgJi4ihE2HQ0FOazm9E0',
    appId: '1:732373512876:web:de909f7e808e9e338f2509',
    messagingSenderId: '732373512876',
    projectId: 'mice-tourism-crew',
    authDomain: 'mice-tourism-crew.firebaseapp.com',
    storageBucket: 'mice-tourism-crew.firebasestorage.app',
    measurementId: 'G-H6XYX2928S',
  );
}
