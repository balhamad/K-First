import 'package:flutter/material.dart';
import 'package:device_frame/device_frame.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'presentation/screens/academics_screen.dart';
import 'presentation/screens/get_involved_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/living_at_k_screen.dart';
import 'presentation/screens/profile_screen.dart';
import 'presentation/screens/saved_screen.dart';
import 'presentation/screens/search_screen.dart';
import 'presentation/screens/sign_in_screen.dart';
import 'presentation/screens/sign_up_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/student_life_screen.dart';
import 'presentation/screens/verification_screen.dart';
import 'presentation/screens/resource_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String? startupError;
  try {
    await dotenv.load(fileName: '.env');

    final supabaseUrl = dotenv.env['SUPABASE_URL']?.trim();
    final supabasePublishableKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY']
        ?.trim();

    if (supabaseUrl == null ||
        supabaseUrl.isEmpty ||
        supabasePublishableKey == null ||
        supabasePublishableKey.isEmpty) {
      startupError =
          'Set SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY in front-end/.env.';
    } else {
      await Supabase.initialize(
        url: supabaseUrl,
        publishableKey: supabasePublishableKey,
      );
    }
  } on Exception catch (error) {
    startupError = error.toString();
  }

  runApp(DiscoverKApp(startupError: startupError));
}

class DiscoverKApp extends StatelessWidget {
  const DiscoverKApp({super.key, this.startupError});

  final String? startupError;

  @override
  Widget build(BuildContext context) {
    final hasSession =
        startupError == null &&
        Supabase.instance.client.auth.currentSession != null;

    return MaterialApp(
      title: 'Discover K',
      debugShowCheckedModeBanner: false,
      builder: (context, child) => DeviceFrame(
        device: Devices.ios.iPhone13,
        isFrameVisible: true,
        orientation: Orientation.portrait,
        screen: child!,
      ),
      initialRoute: hasSession ? '/home' : '/',
      routes: {
        '/': (context) => startupError == null
            ? const SplashScreen()
            : StartupErrorPage(message: startupError!),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/auth': (context) => const VerificationScreen(),
        '/home': (context) => startupError == null
            ? const HomeWelcomeScreen()
            : StartupErrorPage(message: startupError!),
        '/get_involved': (context) => GetInvolvedScreen(),
        '/academics': (context) => AcademicsScreen(),
        '/search': (context) => const SearchScreen(),
        '/saved': (context) => const SavedScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/student_life': (context) => StudentLifeScreen(),
        '/living_at_k': (context) => LivingAtKScreen(),
        '/resource': (context) => const ResourceScreen(),
      },
    );
  }
}

class StartupErrorPage extends StatelessWidget {
  const StartupErrorPage({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Could not connect to Supabase.\n\n$message',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
