// ignore_for_file: prefer_const_constructors, camel_case_types

import 'package:flutter/material.dart';

import '../service/auth_service.dart';

class settings extends StatefulWidget {
  const settings({super.key});

  @override
  State<settings> createState() => _settingstate();
}

class _settingstate extends State<settings> {

  Future<void> signout() {
    return AuthService().signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(onPressed: () {
          signout();
          Navigator.pop(context);
        },
          child: Text("sign out"),

        ),
      ),
    );
  }
}