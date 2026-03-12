import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nikepro/signinSplash.dart';

class SignPage extends StatefulWidget {
   SignPage({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends State<SignPage> {
  final List<String> images = [
    'assets/images/NikeproU1.png',
    'assets/images/NikeproU2.png',
    'assets/images/NikeproU3.png',
    'assets/images/NikeproU4.png',
  ];

  int _currentIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic( Duration(seconds: 5), (timer) {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % images.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          AnimatedSwitcher(
            duration:  Duration(seconds: 2),
            child: Image.asset(
              images[_currentIndex],
              key: ValueKey<String>(images[_currentIndex]),
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          Container(color: Colors.black.withOpacity(0.4)),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding:  EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 75,
                      width: 75,
                      child: Image.asset('assets/images/Nike.png'),
                    ),
                     SizedBox(height: 8),
                     Text(
                      "Free shipping, members-only\nproducts, the best of Nike,\npersonalized for you.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                     SizedBox(height: 32),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding:  EdgeInsets.symmetric(
                                horizontal: 32, vertical: 14),
                          ),
                          child:  Text(
                            'Sign Up',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                         SizedBox(width: 16),
                        OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>  SigninPage()),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side:  BorderSide(
                              color: Colors.white,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding:  EdgeInsets.symmetric(
                                horizontal: 32, vertical: 14),
                          ),
                          child:  Text(
                            'Sign In',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                     SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
