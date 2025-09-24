import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/activities_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // NOTE: Firebase init comes in Phase 3. UI-only for now.
  runApp(const GMTVibesApp());
}

class GMTVibesApp extends StatelessWidget {
  const GMTVibesApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF008080), // teal
      brightness: Brightness.light,
      fontFamily: 'Roboto',
    );
    final dark = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF008080),
      brightness: Brightness.dark,
      fontFamily: 'Roboto',
    );
    return MaterialApp(
      title: 'GMTVibes',
      theme: base,
      darkTheme: dark,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (_) => const WelcomeScreen(),
        '/home': (_) => const HomeScreen(),
        '/activities': (_) => const ActivitiesScreen(),
        '/rewards': (_) => const RewardsScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
