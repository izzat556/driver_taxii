import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:driver_taxi/tabPages/homeTabPage.dart';
import 'package:driver_taxi/pages/navBar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(),
      appBar: AppBar(
        title: Text("data"),
      ),
      drawer: Navbar(),
    );
    // ),
  }
}
