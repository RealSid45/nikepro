import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nikepro/signIn.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final List<String> images = [
    'assets/images/Nike.png',
    'assets/images/Jordan.png',
    'assets/images/Nike.png',
  ];

  int _currentIndex = 0;
  late Timer _imageTimer;
  late Timer _navigationTimer;

  @override
  void initState() {
    super.initState();

    _imageTimer = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % images.length;
      });
    });

    _navigationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Signin()),
      );
    });
  }

  @override
  void dispose() {
    _imageTimer.cancel();
    _navigationTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoSize = size.width * 0.35;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SizedBox(
          height: logoSize,
          width: logoSize,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: child,
                ),
              );
            },
            child: Image.asset(
              images[_currentIndex],
              key: ValueKey<String>(images[_currentIndex]),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}