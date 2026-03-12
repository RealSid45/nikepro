import 'package:flutter/material.dart';
import 'Page1.dart';
import 'Page2.dart';
import 'Page3.dart';
import 'Page4.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final PageController _pageController = PageController();
  int current = 0;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      Page1(onNext: _goToNextPage),
      Page2(onNext: _goToNextPage),
      Page3(onNext: _goToNextPage),
      Page4(),
    ];
  }

  void _goToNextPage() {
    if (current < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  double get progress => (current + 1) / pages.length;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                current = index;
              });
            },
            children: pages,
          ),
          Positioned(
            top: 80,
            left: 24,
            right: 24,
            child: SizedBox(
              height: 4,
              child: LinearProgressIndicator(
                value: progress,
                color: Colors.white,
                backgroundColor: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}