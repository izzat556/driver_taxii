import 'package:flutter/cupertino.dart';

import 'login_page.dart';
import 'register_page.dart';

class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  bool showLoginPage = true;

  void toggleScreen() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return  LoginPage(onTap:toggleScreen);///it will direct to LoginPage and passes a function toggleScreen
    }
    else {
      return  RegisterPage(onTap:toggleScreen);
    }
  }
}
