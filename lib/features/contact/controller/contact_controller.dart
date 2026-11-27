import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/firebase/firebase_service.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/url_helper.dart';
import '../models/contact_message_model.dart';
import '../services/contact_service.dart';

class ContactController extends GetxController {
  static ContactController get instance => Get.find();

  ContactController({ContactService? service})
    : _service = service ?? ContactService();

  final ContactService _service;

  final formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final subjectCtrl = TextEditingController();
  final messageCtrl = TextEditingController();

  final Rx<SubmitStatus> status = SubmitStatus.idle.obs;
  bool get isLoading => status.value == SubmitStatus.loading;

  Future<void> submit(BuildContext context) async {
    if (isLoading) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    final messenger = ScaffoldMessenger.of(context);
    final message = _buildMessage();

    // Firebase not connected → hand the message to the visitor's mail app.
    if (!_service.isAvailable) {
      _snack(messenger, MyTexts.firebaseNotReady);
      await _openEmail(message);
      return;
    }

    status.value = SubmitStatus.loading;
    try {
      await _service.send(message);
      status.value = SubmitStatus.success;
      FirebaseService.logEvent('contact_message_sent');
      _clear();
      _snack(messenger, MyTexts.messageSent);
    } catch (e) {
      debugPrint('Contact submit failed: $e');
      status.value = SubmitStatus.error;
      FirebaseService.logEvent('contact_message_failed');
      // Offer the email fallback so the visitor's message isn't lost.
      _snack(
        messenger,
        MyTexts.messageFailed,
        action: SnackBarAction(
          label: MyTexts.sendByEmail,
          onPressed: () => _openEmail(message),
        ),
      );
    }
  }

  ContactMessageModel _buildMessage() => ContactMessageModel(
    name: nameCtrl.text.trim(),
    email: emailCtrl.text.trim(),
    subject: subjectCtrl.text.trim(),
    message: messageCtrl.text.trim(),
  );

  Future<void> _openEmail(ContactMessageModel m) => UrlHelper.email(
    MyTexts.email,
    subject: m.subject.isEmpty ? 'Portfolio enquiry' : m.subject,
    body: '${m.message}\n\n— ${m.name} (${m.email})',
  );

  void _clear() {
    formKey.currentState?.reset();
    for (final c in [nameCtrl, emailCtrl, subjectCtrl, messageCtrl]) {
      c.clear();
    }
  }

  void _snack(
    ScaffoldMessengerState messenger,
    String text, {
    SnackBarAction? action,
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          action: action,
          duration: Duration(seconds: action == null ? 4 : 10),
        ),
      );
  }

  @override
  void onClose() {
    for (final c in [nameCtrl, emailCtrl, subjectCtrl, messageCtrl]) {
      c.dispose();
    }
    super.onClose();
  }
}
