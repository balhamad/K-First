import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/signin');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF59762), 
      body: SafeArea(
        child: SizedBox(
          width: screenSize.width,
          height: screenSize.height,
          child: Stack(
  children: [
    // 1. Dotted Background Line (Trail)
    Positioned(
      left: -20,
      bottom: 80,
      child: SizedBox(
        width: screenSize.width * 0.85,
        child: Image.asset(
          'assets/bee_trail.png',
          fit: BoxFit.contain,
        ),
      ),
    ),

    // 2. Header: DISCOVER K (Locked near the top)
    Positioned(
      top: 165, // Adjust up/down if needed
      left: 0,
      right: 5,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'DISCOVER',
            style: TextStyle(
              color: Color(0xFF110C26),
              fontSize: 34,
              fontFamily: 'Inria Serif',
              fontWeight: FontWeight.w400,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 60,
            child: Image.asset(
              'assets/k_logo.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'K',
                  style: TextStyle(fontSize: 55, fontWeight: FontWeight.bold),
                );
              },
            ),
          ),
        ],
      ),
    ),

    // 3. Mascot (Buzz Hornet - Positioned lower down like Figma)
    Positioned(
      top: 480, // Increase this number to push the mascot further down
      right: 5, // Adjust this to shift the mascot left/right to match the loop curve
      child: SizedBox(
        width: 140, // Adjust size if needed
        child: Image.asset(
          'assets/buzz_hornet.png',
          fit: BoxFit.contain,
        ),
      ),
    ),
  ],
),
        )
      )
    );
  }
}