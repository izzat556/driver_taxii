// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_string_interpolations

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/message.dart';

class ChatService {
  final FirebaseAuth auth = FirebaseAuth.instance;

  User? getCurrentUser() {
    return auth.currentUser;
  }


  Future<void> updateTextAndTime(String newText, String receiverEmail, String docId, bool inPage) async {
  try {
    await FirebaseFirestore.instance
        .collection("chatsWith${auth.currentUser?.email}")
        .doc("${receiverEmail}") // Provide the document ID of the document you want to update
        .update({
      "text": newText,
      "lastMessageTime": Timestamp.now(),
      //"replyText": replyMessage, // Update the reply text
    });
  } catch (e) {
    await FirebaseFirestore.instance
        .collection("chatsWith${auth.currentUser?.email}")
        .doc("${receiverEmail}")
        .set({
      "receiver": receiverEmail,
      "lastMessageTime": Timestamp.now(),
      "text": newText,
      //"replyText": replyMessage, // Set the reply text
      "unreadMessage": [],
    });
  }

  try {
    var documentSnapshot = await FirebaseFirestore.instance
        .collection("chatsWith$receiverEmail")
        .doc("${auth.currentUser?.email}")
        .get();
    var data = documentSnapshot.data();

    // Retrieve the value of the "unreadMessage" field
    List unreadMessageList = data?["unreadMessage"];

    if (inPage) {
      unreadMessageList;
    } else {
      unreadMessageList.add(docId);
    }
    await FirebaseFirestore.instance
        .collection("chatsWith${receiverEmail}")
        .doc("${auth.currentUser?.email}") // Provide the document ID of the document you want to update
        .update({
      "text": newText,
      "lastMessageTime": Timestamp.now(),
      //"replyText": replyMessage, // Update the reply text
      "unreadMessage": unreadMessageList,
    });
  } catch (e) {
    await FirebaseFirestore.instance
        .collection("chatsWith${receiverEmail}")
        .doc("${auth.currentUser?.email}")
        .set({
      "receiver": "${auth.currentUser?.email}",
      "lastMessageTime": Timestamp.now(),
      "text": newText,
      //"replyText": replyMessage, // Set the reply text
      "unreadMessage": [docId],
      "uid": auth.currentUser?.uid,
    });
  }
}

  Future<void> deleteCurrentUser(String receiver) async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    DocumentReference documentReference = FirebaseFirestore.instance
        .collection('chatsWith${auth.currentUser?.email}')
        .doc(receiver);
    print("chat deleted");

    await documentReference.delete();

    CollectionReference collectionReference = FirebaseFirestore.instance
        .collection("${auth.currentUser!.email}")
        .doc("4325432")
        .collection("${receiver}");

// Get all documents in the collection
    QuerySnapshot querySnapshot = await collectionReference.get();

// Iterate over each document and delete it
    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
  Future<void> deleteMessageFromCurrentUser(String receiver, docId) async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    DocumentReference documentReference = FirebaseFirestore.instance
        .collection('${auth.currentUser?.email}')
        .doc("4325432")
        .collection(receiver)
        .doc(docId);
    await documentReference.delete();///delete from user

  }
  Future<void> deleteMessageFromBothUsers(String receiver, docId) async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    DocumentReference documentReference = FirebaseFirestore.instance
        .collection('${auth.currentUser?.email}')
        .doc("4325432")
        .collection(receiver)
        .doc(docId);
    await documentReference.delete();///delete from user


    final FirebaseAuth authh = FirebaseAuth.instance;
    DocumentReference documentReferencee = FirebaseFirestore.instance
        .collection('${receiver}')
        .doc("4325432")
        .collection("${authh.currentUser?.email}")
        .doc(docId);
    await documentReferencee.delete();///delete from receiver
  }

  Future<void> deleteFromBothUser(String receiver) async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    DocumentReference documentReference = FirebaseFirestore.instance
        .collection('chatsWith${auth.currentUser?.email}')
        .doc(receiver);
    print("chat deleted");

    // Delete the document
    await documentReference.delete();
    final FirebaseAuth authh = FirebaseAuth.instance;
    DocumentReference documentReferencee = FirebaseFirestore.instance
        .collection('chatsWith${receiver}')
        .doc("${authh.currentUser?.email}");
    print("chat deleted");

    // Delete the document
    await documentReferencee.delete();


    CollectionReference collectionReference = FirebaseFirestore.instance
        .collection("${auth.currentUser!.email}")
        .doc("4325432")
        .collection("${receiver}");

// Get all documents in the collection
    QuerySnapshot querySnapshot = await collectionReference.get();

// Iterate over each document and delete it
    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      await doc.reference.delete();
    }


    CollectionReference collectionReferencee = FirebaseFirestore.instance
        .collection("${receiver}")
        .doc("4325432")
        .collection("${auth.currentUser!.email}");

// Get all documents in the collection
    QuerySnapshot querySnapshott = await collectionReferencee.get();

// Iterate over each document and delete it
    for (QueryDocumentSnapshot doc in querySnapshott.docs) {
      await doc.reference.delete();
    }
  }
  void readMessage(){

  }

  Future<String> sendMessage(String reciverEmail, message, bool inPage, String replyMessage) async {
    final String currentUserID = auth.currentUser!.uid;
    final String currentUserEmail = auth.currentUser!.email.toString();
    final Timestamp timestamp = Timestamp.now();

   Message newmessage = Message(
        replyMessage: replyMessage, // Assuming replyMessage is a String
        message: message, 
        reciverEmail: reciverEmail,
        senderID: currentUserID, 
        senderEmail: currentUserEmail, 
        timestamp: timestamp,
        isRead: inPage
    );
    DocumentReference newDocRef= await FirebaseFirestore.instance
        .collection("${auth.currentUser!.email}")
        .doc("4325432")
        .collection("${newmessage.reciverEmail}")
        .add(newmessage.toMap());

    await FirebaseFirestore.instance
        .collection("${newmessage.reciverEmail}")
        .doc("4325432")
        .collection("${auth.currentUser!.email}")
        .doc("${newDocRef.id}")
        .set(newmessage.toMap());
    return newDocRef.id;
  }
  }

 
