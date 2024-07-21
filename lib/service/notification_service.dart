
import 'dart:convert';

import 'package:http/http.dart' as http;

class Notifications{

  Future<void> sendNotification(String deviceToken, email, message) async {
    const String serverKey = 'AAAAE52u1mU:APA91bGgYZ7PIZSEfFXDVh-Wu3ycuEHCSm3tP9SEu7YxMn0D_1W4nOBJHjOWfk4iksKdtVphqh91n2tQubLq40zkP8p7ttWYWPvEQsO544HgkU5cMa9zB_jtzD4sbBeXa7ObweyUAJtR'; // Replace with your FCM server key
    final String notificationTitle = email;
    final String notificationBody = message;

    try {
      final response = await http.post(
        Uri.parse('https://fcm.googleapis.com/fcm/send'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'key=$serverKey',
        },
        body: jsonEncode(
          <String, dynamic>{
            'notification': <String, dynamic>{
              'body': notificationBody,
              'title': notificationTitle,
            },
            'priority': 'high',
            'data': <String, dynamic>{
              'click_action': 'FLUTTER_NOTIFICATION_CLICK',
              'id': '1',
              'status': 'done'
            },
            'to': deviceToken,
          },
        ),
      );

      print("Notification sent successfully: ${response.body}");
    } catch (e) {
      print("Failed to send notification: $e");
    }
  }
}