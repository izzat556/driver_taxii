<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'mainPages/VoytiOrDefaultPage.dart';
void main(List<String> args) {
  runApp( const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyApp(),
  ));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Mainpage();
  }
}
=======
import 'dart:async';

import 'package:driver_taxi/auth_bloc/login_page/auth_bloc.dart';

import 'package:driver_taxi/pages/auth_gate.dart';
import 'package:driver_taxi/pages/home_page.dart';
import 'package:driver_taxi/service/auth_service.dart';
import 'package:driver_taxi/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create:(BuildContext context)=> AuthBloc() 
        ),
      ], 
    child: const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    )
   );
  }
}


>>>>>>> 9ab2717af4a61b40d99ce3d2d51078234268c1e1
