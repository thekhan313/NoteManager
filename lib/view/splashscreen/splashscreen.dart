import 'dart:async';
import 'package:flutter/material.dart';
import 'package:task/services/authwrapper/authwrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Animation controller for linear progress indicator
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // progress duration
    )..forward();

    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AuthWrapper()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Your logo or app name
              const Text(
                "Note Manager",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 50),

              // Linear progress indicator with animation
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) => LinearProgressIndicator(
                  value: _controller.value,
                  backgroundColor: Colors.grey[300],
                  color: Colors.black,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 10),
              const Text("Loading...", style: TextStyle(color: Colors.black54)),
            ],
          ),
        ),
      ),
    );
  }
}
