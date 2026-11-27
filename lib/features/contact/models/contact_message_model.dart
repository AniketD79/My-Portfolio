import 'package:cloud_firestore/cloud_firestore.dart';

class ContactMessageModel {
  const ContactMessageModel({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
  });

  final String name;
  final String email;
  final String subject;
  final String message;

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'subject': subject,
    'message': message,
    'createdAt': FieldValue.serverTimestamp(),
    'source': 'portfolio-web',
    'read': false,
  };
}
