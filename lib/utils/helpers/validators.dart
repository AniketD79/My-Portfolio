import '../constants/text_strings.dart';

class AValidators {
  AValidators._();

  static final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  static String? required(String? value) =>
      (value == null || value.trim().isEmpty) ? MyTexts.requiredField : null;

  static String? email(String? value) {
    final empty = required(value);
    if (empty != null) return empty;
    return _emailRegex.hasMatch(value!.trim()) ? null : MyTexts.invalidEmail;
  }

  static String? message(String? value) {
    final empty = required(value);
    if (empty != null) return empty;
    return value!.trim().length < 10 ? MyTexts.messageTooShort : null;
  }
}
