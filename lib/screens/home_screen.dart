import 'package:flutter/material.dart';
import '../widgets/shared_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Placeholders; Phase 3 will bind to Firestore + Function
  int level = 1;
  int points = 0;
  int prevThreshold = 0;
  int nextThreshold = 100;

  @override
  Widget build(BuildContext context) {
    final value = (points - prevThreshold).clamp(0, nextThreshold - prevThreshold);
    final max = (nextThreshold - prevThreshold).clamp(1, 1 << 30);
    final progress = value / max;

    return Scaffold(
      appBar: AppBar(title: const Text('GMTVibes')),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 0),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Level $level', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 8),
            Text('Points: $points / $nextThreshold'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/activities'),
                child: const Text('Check In'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
