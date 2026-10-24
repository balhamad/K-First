import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'sign_in_screen.dart'; // Makes sure you can navigate back to Sign In

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 1. Bottom Background Trail Line Asset (Aligned to the bottom like Sign In)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/bee_trail_signup.png',
                fit: BoxFit.cover,
              ),
            ),

            // 2. Main Scrollable Form Content
            Center(
              child: Container(
                width: screenSize.width > 450 ? 400 : screenSize.width,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back Button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, color: Color(0xFF110C26)),
                      ),
                      const SizedBox(height: 20),

                      // Header Style: "Sign up" Text
                      Text(
                        'Sign up',
                        style: GoogleFonts.alata(
                          color: const Color(0xFF110C26),
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Form Fields Section (First Name, Last Name, Email, Password, Confirm Password)
                      _buildInputField('First Name'),
                      const SizedBox(height: 16),
                      _buildInputField('Last Name'),
                      const SizedBox(height: 16),
                      _buildInputField('abc@koo.edu'),
                      const SizedBox(height: 16),
                      _buildInputField('Your password', isPassword: true),
                      const SizedBox(height: 16),
                      _buildInputField('Confirm password', isPassword: true),
                      const SizedBox(height: 24),

                      // Main Interactive Action Button: "SIGN UP"
                      Center(
                        child: InkWell(
                          onTap: () {
                            // Action for when the user submits their sign up registration form
                            Navigator.pushNamed(context, '/auth');
                          },
                          child: Container(
                            width: 271,
                            height: 58,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59762),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                'SIGN UP',
                                style: GoogleFonts.alata(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // "OR" Divider text layout line
                      Center(
                        child: Text(
                          'OR',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.alata(
                            color: const Color(0xFF9D9B9B),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // "Already have an account?" Footer Label Text & Redirection Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: GoogleFonts.alata(
                              color: const Color(0xFF110C26),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Sign in',
                              style: GoogleFonts.alata(
                                color: const Color(0xFFFF9500),
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 60), // Extra bottom padding so content scrolls clear of the trail asset
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper builder widget to cleanly structure input textboxes
  Widget _buildInputField(String hintText, {bool isPassword = false}) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFE4DEDE)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Center(
        child: TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hintText,
            hintStyle: GoogleFonts.alata(
              color: const Color(0xFF747688),
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}