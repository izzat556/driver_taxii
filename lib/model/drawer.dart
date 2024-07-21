import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver_taxi/model/light.dart';
import 'package:driver_taxi/service/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'settings.dart';

class MyDraw extends StatefulWidget {
  const MyDraw(Color white, {super.key});

  @override
  State<MyDraw> createState() => _MyDrawState();
}

class _MyDrawState extends State<MyDraw> {
  //logout
  void logout() {
    final auth = AuthService();
    auth.signOut();
  }
  
 ImageProvider<Object>? _image;

  // Function to select image from gallery
  Future<void> _selectImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        _image = FileImage(
          File(pickedImage.path),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.grey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 100,
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: _image ?? const AssetImage("lib/assets/dow.png"),
                      ),
                      Positioned(
                        bottom: -10,
                        left: 60,
                        child: IconButton(
                          onPressed:_selectImage, // Call _selectImage when the icon is pressed
                          icon: const Icon(Icons.add_a_photo),
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: const Text(
                  "HOME",
                  style: TextStyle(color: Colors.black),
                ),
                leading: const Icon(
                  Icons.home,
                  color: Colors.black,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: const Text(
                  "Settings",
                  style: TextStyle(color: Colors.black),
                ),
                leading: const Icon(
                  Icons.settings,
                  color: Colors.black,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const settings()));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: const Text(
                  "Light",
                  style: TextStyle(color: Colors.black),
                ),
                leading: const Icon(
                  Icons.light,
                  color: Colors.black,
                ),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const Light()));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                title: const Text(
                  "LOG OUT",
                  style: TextStyle(color: Colors.black),
                ),
                leading: const Icon(
                  Icons.logout,
                  color: Colors.black,
                ),
                onTap: () {
                  final FirebaseAuth authService = FirebaseAuth.instance;
                  FirebaseFirestore.instance
                      .collection("Users")
                      .doc(authService.currentUser?.email)
                      .update({"status": Timestamp.now()});
                  FirebaseAuth.instance.signOut();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
