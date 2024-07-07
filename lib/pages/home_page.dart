// ignore_for_file: non_constant_identifier_names, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver_taxi/service/chat_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../model/drawer.dart';
import '../service/auth_service.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  final String message;
  const HomePage({super.key, required this.message});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final ChatService chatService = ChatService();
  final AuthService authService = AuthService();
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  String deviceToken = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    firebaseMessaging.getToken().then((token) {
      setState(() {
        deviceToken = token!;
      });
      print("Device Token: $deviceToken");
      // After obtaining the device token, update Firestore
      updateFirestoreWithToken();
    });
  }

  void updateFirestoreWithToken() {
    if (authService.auth.currentUser != null) {
      FirebaseFirestore.instance
          .collection("Users")
          .doc(authService.auth.currentUser!.email)
          .update({
        "status": "online",
        "deviceToken": deviceToken
      }).then((_) {
        print("Firestore updated with device token");
      }).catchError((error) {
        print("Failed to update Firestore: $error");
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused) {
      FirebaseFirestore.instance.collection("Users")
          .doc(authService.auth.currentUser?.email)
          .update(
          {
            "status": Timestamp.now()
          });
      print('App is in the background');
    } else if (state == AppLifecycleState.resumed) {
      FirebaseFirestore.instance.collection("Users")
          .doc(authService.auth.currentUser?.email)
          .update(
          {
            "status": "online"
          });
      print('App is in the foreground');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MyDraw(Colors.white),
      appBar: AppBar(
        backgroundColor: Colors.grey.shade400,
        title: const Text(
          "HOME",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SearchPage()));
            },
            icon: const Icon(Icons.search),
          )
        ],
      ),
      body: UserList(),
    );
  }


  Widget UserList() {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('chatsWith${authService.getCurrentUser()?.email}')
          .snapshots(),
      builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text('Loading...');
        }

        // Check if there is no data
        if (snapshot.data!.docs.isEmpty) {
          return const Text('No data available');
        }

        var sortedDocs = snapshot.data!.docs.cast<DocumentSnapshot>().toList()
          ..sort(
              (a, b) => b['lastMessageTime'].compareTo(a['lastMessageTime']));

        // Build the list of items
        return ListView.builder(
          itemCount: sortedDocs.length,
          itemBuilder: (context, index) {
            var document = sortedDocs[index];
            var receiver = document['receiver'];
            var text = document['text'];
            List unreadMessage = document["unreadMessage"];
            int count = unreadMessage.length;
            print(count);
            String truncatedText = text != null && text.length > 25
                ? text.substring(0, 25)
                : text ?? "no message";
            var sendTime = (document['lastMessageTime'] as Timestamp).toDate();

            return GestureDetector(
              onLongPress: () async {
                  chatService.deleteFromBothUser(receiver);
              },

              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey,
                  ),
                  child: ListTile(
                    trailing: Column(
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          width: 20, // Set the desired width
                          height: 20, // Set the desired height
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                Colors.blue, 
                                // Set the desired background color
                          ),
                          // You can optionally add child widgets here
                          child:  Center(child: Text("${count}")),
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        // Text(
                        //   '${DateFormat.jm().format(sendTime)}', // Display only the time
                        //   style: const TextStyle(
                        //     fontSize: 12.0,
                        //     color: Colors.black,
                        //   ),
                        // ),
                      ],
                    ),
                    title: Text(
                      '$receiver',
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      "$truncatedText",
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () async {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => ChatPage(
                      //       reciverEmail: receiver,
                      //     ),
                      //   ),
                      // );

                    },
                    onLongPress: (){
                      showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Delete chat'),
                          content: const Text(
                              "Are you sure you want to delete this chat?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                chatService.deleteFromBothUser(receiver);
                                  Navigator.of(context).pop();
                              },
                              child: Text(
                                'Delete for me and $receiver',
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 20),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                chatService.deleteCurrentUser(receiver);
                                  Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Delete for me ',
                                style: TextStyle(
                                    color: Colors.red, fontSize: 20),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                    color: Colors.blue, fontSize: 20),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                    },

                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
