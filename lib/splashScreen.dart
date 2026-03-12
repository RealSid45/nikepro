import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nikepro/signPage.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  void initState() {
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (BuildContext context) {
        return SignPage();
      }));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          height: 150,
          width: 150,
          child: Image.asset("assets/images/Nike.png"),
        ),
      ),
    );
  }
}
