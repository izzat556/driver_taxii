import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import 'pages/auth_gate.dart';
import 'pages/home_page.dart';
import 'service/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  AuthService auth =AuthService();
  startTimer(){
    Timer(Duration(seconds: 4), () async
    {
      if(await auth.getCurrentUser() != null)
      {
        Navigator.push(context, MaterialPageRoute(builder: (c)=> HomePage(message: '',)));
      }
      else
      {
        Navigator.push(context, MaterialPageRoute(builder: (c)=> const AuthGate()));
      }
    }
    );
  }

  void initState(){
    super.initState();
    startTimer();
  }
  
  @override
  Widget build(BuildContext context) {
    return Material(
      child:Container(
        color: Colors.grey[300],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

             Padding(
             padding: const EdgeInsets.all(0),
             child: Lottie.asset("lib/images/taxi.json"),
             ),
             const SizedBox(height: 20,),
               Text(
                "Driver",
                style: GoogleFonts.dmSerifDisplay(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}