import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shep_bible/features/home/presentation/main_navigation_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  String _displayText = "";
  final String _fullText = "잃어버린 어린 양을 찾아가는 중입니다..";
  Timer? _typingTimer;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _startTyping();
    _navTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MainNavigationPage()),
        );
      }
    });
  }

  void _startTyping() {
    int currentIndex = 0;
    // Calculate speed to finish typing before navigation (roughly 3s/text_length)
    // 20 chars in 3000ms is ~150ms per char. Let's make it slightly faster to finish before fade out.
    const duration = Duration(milliseconds: 100);
    
    _typingTimer = Timer.periodic(duration, (timer) {
      if (currentIndex < _fullText.length) {
        if (mounted) {
          setState(() {
            _displayText += _fullText[currentIndex];
          });
          currentIndex++;
        }
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _navTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/splash_sheep.png',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            Text(
              _displayText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3E2723), // Dark Brown to match theme
              ),
            ),
          ],
        ),
      ),
    );
  }
}
