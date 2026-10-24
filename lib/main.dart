import 'package:flutter/material.dart';
import 'package:device_frame/device_frame.dart';

import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/sign_in_screen.dart';
import 'presentation/screens/sign_up_screen.dart';
import 'presentation/screens/verification_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/student_life_screen.dart';
import 'presentation/screens/living_at_k_screen.dart';
import 'presentation/screens/get_involved_screen.dart';
import 'presentation/screens/academics_screen.dart';
import 'presentation/screens/search_screen.dart';
import 'presentation/screens/saved_screen.dart';
import 'presentation/screens/profile_screen.dart';

void main() => runApp(const DiscoverKApp());

class DiscoverKApp extends StatelessWidget {
  const DiscoverKApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discover K',
      debugShowCheckedModeBanner: false,
      builder: (context, child) => DeviceFrame(
        device: Devices.ios.iPhone13,
        isFrameVisible: true,
        orientation: Orientation.portrait,
        screen: child!,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/auth': (context) => const VerificationScreen(),

        // 2. Map the primary home dashboard screen path here
        '/home': (context) => const HomeWelcomeScreen(),

        '/get_involved': (context) => const GetInvolvedScreen(),
        '/academics': (context) => const AcademicsScreen(),
        '/search': (context) => const SearchScreen(),
        '/saved': (context) => const SavedScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/student_life': (context) => const StudentLifeScreen(),
        '/living_at_k': (context) => const LivingAtKScreen(),
      },
    );
  }
}
