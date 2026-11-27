// Firebase configuration for project `myportfolio-84a57` (web app).
// Can be regenerated with:
//   flutterfire configure --project=myportfolio-84a57 --platforms=web
//
// These values are public client identifiers, not secrets. Protect the
// project with Firestore rules (firestore.rules) and, optionally, App Check.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    throw UnsupportedError('This portfolio is configured for web only.');
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyABffMyPp8rbZt9-ZmzmsjZNZ5JsgIgzdM',
    appId: '1:455512841207:web:b956b7242ec5b918492cf2',
    messagingSenderId: '455512841207',
    projectId: 'myportfolio-84a57',
    authDomain: 'myportfolio-84a57.firebaseapp.com',
    storageBucket: 'myportfolio-84a57.firebasestorage.app',
    measurementId: 'G-G0ZY1W2E9J',
  );
}
