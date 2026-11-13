import 'dart:async'; // 1. Added import for Timer tools

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  // Store the 4 digits entered by the user
  final List<String> _pin = ['', '', '', ''];

  // Timer state variables
  int _secondsRemaining = 20;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  // Starts the countdown loop
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _timer?.cancel();
          }
        });
      }
    });
  }

  // Resets and restarts the countdown
  void _resendCode() {
    if (_secondsRemaining == 0) {
      setState(() {
        _secondsRemaining = 20;
      });
      _startTimer();
    }
  }

  // Handle number pad button clicks
  void _onKeyTap(String value) {
    setState(() {
      for (int i = 0; i < _pin.length; i++) {
        if (_pin[i].isEmpty) {
          _pin[i] = value;
          break;
        }
      }
    });
  }

  // Handle backspace clicks
  void _onBackspace() {
    setState(() {
      for (int i = _pin.length - 1; i >= 0; i--) {
        if (_pin[i].isNotEmpty) {
          _pin[i] = '';
          break;
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Prevents memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          width: 402,
          height: 874,
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              // 1. Back Arrow Button
              Positioned(
                left: 28,
                top: 55,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF110C26),
                    size: 24,
                  ),
                ),
              ),

              // 2. Header Title Text Element
              Positioned(
                left: 28,
                top: 100,
                child: Text(
                  'Verification',
                  style: GoogleFonts.alata(
                    color: const Color(0xFF110C26),
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              // 3. Sub-Header Context Description Field Block
              Positioned(
                left: 28,
                top: 142,
                child: SizedBox(
                  width: 280,
                  child: Text(
                    "We've send you the verification code to your email. Enter code to continue.",
                    style: GoogleFonts.alata(
                      color: const Color(0xFF110C26),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                    ),
                  ),
                ),
              ),

              // 4. Native Verification Code Input Field Placeholders Row Grid
              Positioned(
                left: 28,
                top: 215,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(4, (index) {
                    return Container(
                      width: 65,
                      height: 60,
                      margin: const EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: _pin[index].isNotEmpty
                              ? const Color(0xFFF59762)
                              : const Color(0xFFE4DEDE),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          _pin[index],
                          style: GoogleFonts.alata(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF110C26),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // 5. Main Interactive Primary Action Submit Button Layer: "CONTINUE"
              Positioned(
                left: 28,
                top: 300,
                child: InkWell(
                  onTap: () {
                    // Navigate to Home page and remove back history
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/home',
                      (route) => false,
                    );
                  },
                  child: Container(
                    width: 345,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59762),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'CONTINUE',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.alata(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // 6. Live Dynamic Re-send Active Action Timer Text Element
              Positioned(
                left: 0,
                right: 0,
                top: 375,
                child: Center(
                  child: GestureDetector(
                    onTap: _resendCode,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: _secondsRemaining > 0
                                ? 'Re-send code in '
                                : 'Didn\'t get it? ',
                            style: GoogleFonts.alata(
                              color: const Color(0xFF110C26),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: _secondsRemaining > 0
                                ? '0:${_secondsRemaining.toString().padLeft(2, '0')}'
                                : 'Resend Code',
                            style: GoogleFonts.alata(
                              color: const Color(0xFFFF9500),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

              // 7. Bee Trail Decorative Graphic Asset Background
              Positioned(
                left: 10,
                right: 0,
                top: 350,
                child: Opacity(
                  opacity: 0.9,
                  child: Image.asset(
                    'assets/bee trails  1.png',
                    height: 300,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(),
                  ),
                ),
              ),
          
              // 8. Custom Numeric Keypad
              Positioned(
                left: 0,
                right: 0,
                bottom: 40, // Shifted slightly higher to ensure safety inside frame margins
                child: _buildNumberPad(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Completed custom helper code block layout to form the grid matrix
  Widget _buildNumberPad() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('1', 'ABC'),
              _buildKey('2', 'DEF'),
              _buildKey('3', 'GHI'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('4', 'JKL'),
              _buildKey('5', 'MNO'),
              _buildKey('6', 'PQR'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildKey('7', 'STU'),
              _buildKey('8', 'TUV'),
              _buildKey('9', 'WXYZ'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Empty alignment container on the left side
              const SizedBox(width: 80, height: 50),
              _buildKey('0', ''),
              // Functional Backspace action button on the right side
              SizedBox(
                width: 80,
                height: 50,
                child: InkWell(
                  onTap: _onBackspace,
                  borderRadius: BorderRadius.circular(8),
                  child: const Center(
                    child: Icon(
                      Icons.backspace_outlined,
                      color: Color(0xFF110C26),
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Individual button logic generator matching iOS layouts
  Widget _buildKey(String number, String subText) {
    return SizedBox(
      width: 80,
      height: 50,
      child: InkWell(
        onTap: () => _onKeyTap(number),
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              style: GoogleFonts.alata(
                fontSize: 24,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF110C26),
              ),
            ),
            if (subText.isNotEmpty)
              Text(
                subText,
                style: GoogleFonts.alata(
                  fontSize: 9,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF7F7979),
                  letterSpacing: 0.5,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
