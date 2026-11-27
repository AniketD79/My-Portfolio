import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../services/firebase/firebase_config.dart';
import '../../../services/firebase/firebase_service.dart';
import '../models/contact_message_model.dart';

/// Data layer for contact submissions (Cloud Firestore).
class ContactService {
  /// Firestore's web SDK never fails a write when it can't reach the backend
  /// (e.g. database not created, network blocked) — it keeps retrying. Cap
  /// the wait so the UI can recover.
  static const Duration timeout = Duration(seconds: 15);

  bool get isAvailable => FirebaseService.isReady;

  /// Throws [TimeoutException] if the server doesn't acknowledge in time,
  /// or [FirebaseException] (e.g. `permission-denied`) if it rejects it.
  Future<void> send(ContactMessageModel message) async {
    if (!isAvailable) {
      throw StateError('Firebase is not configured');
    }
    await FirebaseFirestore.instance
        .collection(FirebaseConfig.messagesCollection)
        .add(message.toJson())
        .timeout(timeout);
  }
}
