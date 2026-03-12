import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class Page2 extends StatelessWidget {
  final VoidCallback? onNext;

  Page2({super.key, this.onNext});

  final List<String> images = [
    'assets/images/Nike Grid 1.png',
    'assets/images/Nike Grid 2.jpg',
    'assets/images/Nike Grid 3.jpg',
    'assets/images/Nike Grid 4.jpg',
    'assets/images/Nike Grid 5.jpg',
    'assets/images/Nike Grid 6.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: MasonryGridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    images[index],
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),
          Container(color: Colors.black.withOpacity(0.4)),
          const Positioned(
            top: 100,
            left: 30,
            right: 30,
            child: Text(
              "To personalise your experience and connect you to sport, we've got a few questions for you.",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                height: 1.4,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: const StadiumBorder(),
                  minimumSize: const Size(100, 50),
                  elevation: 0,
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}