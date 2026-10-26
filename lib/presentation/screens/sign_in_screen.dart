import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center( // Centers the entire card on wider screens like desktops
        child: SizedBox(
          width: screenSize.width > 450 ? 400 : screenSize.width, // Limits max-width on computers
          height: screenSize.height,
          child: SingleChildScrollView(
            child: SizedBox(
              width: screenSize.width > 450 ? 400 : screenSize.width,
              height: screenSize.height,
              child: Stack(
                children: [
                  // 1. Bottom Background Trail Line Asset
                  Positioned(
                    right:   0,
                    left:    0,
                    bottom:  0,
                    child: SizedBox(
                      width: 380, // Lock asset scale so it doesn't distort on wide windows
                      child: Image.asset(
                        'assets/buzzing trail 2 .png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  // 2. Main Content Form Fields Container
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: screenSize.height * 0.12),
                        
                        // Main Application Header branding title
                        const Center(
                          child: Text(
                            'Discover K',
                            style: TextStyle(
                              color: Color(0xFF110C26),
                              fontSize: 32,
                              fontFamily: 'Inria Serif',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: screenSize.height * 0.08),

                        const Text(
                          'Sign in',
                          style: TextStyle(
                            color: Color(0xFF110C26),
                            fontSize: 24,
                            fontFamily: 'Alata',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Real Functional Email Text Input Component
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: 'abc@kzoo.edu',
                            prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF747688), size: 20),
                            hintStyle: const TextStyle(color: Color(0xFF747688), fontFamily: 'Alata', fontSize: 15),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(vertical: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Real Functional Password Text Input Component
                        TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Your password',
                            prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF747688), size: 20),
                            suffixIcon: const Icon(Icons.visibility_off_outlined, color: Color(0xFF747688), size: 20),
                            hintStyle: const TextStyle(color: Color(0xFF747688), fontFamily: 'Alata', fontSize: 15),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(vertical: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Remember Me and Forgot Password Action Bar Alignment
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Transform.scale(
                                  scale: 0.75,
                                  alignment: Alignment.centerLeft,
                                  child: Switch(
                                    value: true,
                                    activeThumbColor: const Color(0xFFFF9500),
                                    trackColor: WidgetStateProperty.all(const Color(0xFFFF9500).withValues(alpha: 0.3)),
                                    onChanged: (bool val) {},
                                  ),
                                ),
                                const Text(
                                  'Remember Me',
                                  style: TextStyle(color: Color(0xFF110C26), fontSize: 13, fontFamily: 'Alata'),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(padding: EdgeInsets.zero),
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(color: Color(0xFF110C26), fontSize: 13, fontFamily: 'Alata'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Interactive Sign In Button Container
                        SizedBox(
                          width: double.infinity,
                          height: 58,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF59762), 
                              foregroundColor: Colors.white,
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/home');
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'SIGN IN',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontFamily: 'Alata'),
                                ),
                                SizedBox(width: 10),
                                Icon(Icons.arrow_forward, size: 18),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // "OR" Divider block text spacing layout element
                        const Center(
                          child: Text(
                            'OR',
                            style: TextStyle(color: Color(0xFF747688), fontSize: 14, fontFamily: 'Alata'),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Redirection Footer text box linking up register layout
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Don't have an account? ",
                                style: TextStyle(color: Color(0xFF110C26), fontSize: 14, fontFamily: 'Alata'),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, '/signup');
                                },
                                child: const Text(
                                  'Sign up',
                                  style: TextStyle(
                                    color: Color(0xFFF59762),
                                    fontSize: 14,
                                  fontFamily: 'Alata',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
}