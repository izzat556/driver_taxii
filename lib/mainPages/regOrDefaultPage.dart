import 'package:driver_taxi/mainPages/SplashScreenPage.dart';
import 'package:flutter/material.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const  Text( 
          
          "assalom aleykum bratim ",
        ), backgroundColor: Colors.cyan,
        centerTitle: true,
      ),
      body: MySplashScreen(),
    );
  }
}
