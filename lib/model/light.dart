import 'package:flutter/material.dart';

class Light extends StatefulWidget {
  const Light({Key? key}) : super(key: key);

  @override
  State<Light> createState() => _LightState();
}

class _LightState extends State<Light> {
  bool switchValue = false;
  bool isLightOn = false;

  void toggleSwitch() {
    setState(() {
      switchValue = !switchValue;
      isLightOn = switchValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Switch'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              isLightOn ? Icons.lightbulb : Icons.lightbulb_outline,
              size: 100,
              color: isLightOn ? Colors.yellow : Colors.grey,
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: toggleSwitch,
              child: Container(
                width: 50.0,
                height: 30.0,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20.0),
                  color: switchValue ? Colors.green : Colors.grey[400],
                ),
                child: Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      left: switchValue ? 20.0 : 0.0,
                      child: Container(
                        width: 30.0,
                        height: 30.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
