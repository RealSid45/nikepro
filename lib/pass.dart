import 'package:flutter/material.dart';

class Pass extends StatefulWidget {
  const Pass({super.key});

  @override
  State<Pass> createState() => _PassState();
}

class _PassState extends State<Pass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Pass"),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 24,),
            Stack(
              children: [
                Center(
                  child: Container(
                  height: 450,
                  width: 350,
                                ),
                ),
                Positioned(
                  left: 60,
                  right: 60,
                  bottom: 40,
                  child: Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/images/QR.jpg"))
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                    left: 150,
                    right: 150,
                    child: Text("Sidharth Biju",style: TextStyle(fontSize: 16),)),
                Positioned(
                    top: 65,
                    left: 100,
                    right: 90,
                    child: Text("Member Since October 2025",style: TextStyle(fontSize: 14),)),
              ],
            ),
            SizedBox(height: 8,),
            Center(child: Text("Check in easily and get personalized service at\nNike stores and events."))
          ],
        ),
      ),
    );
  }
}
