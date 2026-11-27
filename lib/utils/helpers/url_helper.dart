import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlHelper {
  UrlHelper._();

  static Future<bool> open(String url) async {
    if (url.isEmpty) return false;
    final uri = Uri.parse(url);
    try {
      return await launchUrl(uri, webOnlyWindowName: '_blank');
    } catch (e) {
      debugPrint('Could not launch $url: $e');
      return false;
    }
  }

  static Future<bool> email(String address, {String? subject, String? body}) {
    final params = <String, String>{
      if (subject != null && subject.isNotEmpty) 'subject': subject,
      if (body != null && body.isNotEmpty) 'body': body,
    };
    final uri = Uri(
      scheme: 'mailto',
      path: address,
      query: params.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
          .join('&'),
    );
    return open(uri.toString());
  }

  static Future<bool> call(String phone) => open('tel:$phone');
}
