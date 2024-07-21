import 'package:cloud_firestore/cloud_firestore.dart';

class Message {

  final String message;
  final String reciverEmail;
  final String senderID;
  final String senderEmail;
  final Timestamp timestamp;
  final bool isRead;
  final String replyMessage;

  Message(
      {required this.message,
      required this.reciverEmail,
      required this.senderID,
      required this.senderEmail,
      required this.timestamp,
      required this.isRead,
      required this.replyMessage
  });

  Map<String, dynamic> toMap() {
    return {
      'senderID': senderID,
      'senderEmail': senderEmail,
      'reciverEmail': reciverEmail,
      'message': message,
      'timestamp': timestamp,
      'isRead' : isRead,
      'replytext' : replyMessage,
    };
  }
}
