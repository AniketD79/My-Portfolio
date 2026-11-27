/// Firebase feature switches.
class FirebaseConfig {
  FirebaseConfig._();

  /// Master switch. When false the app runs fully offline and the contact
  /// form falls back to opening the visitor's email client.
  static const bool enabled = true;

  /// Google Analytics (uses `measurementId` from firebase_options.dart).
  static const bool analyticsEnabled = true;

  /// Firestore collection that stores contact form submissions.
  static const String messagesCollection = 'contact_messages';
}
