import 'package:flutter/material.dart';
import '../widgets/shared_bottom_nav.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholders; Phase 3 will query achievements + user badges
    final progress = 0.25;
    final badges = const [
      'badge_welcome',
      'badge_level2',
      'badge_level3',
      'badge_level4',
      'badge_level5',
      'badge_streak3',
      'badge_streak7',
      'badge_mystery',
    ];
    final unlocked = {'badge_welcome'};

    return Scaffold(
      appBar: AppBar(title: const Text('Rewards')),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 2),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 8),
            const Text('Progress to next level'),
            const SizedBox(height: 16),
            const Text('Badges', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                children: badges.map((id) {
                  final isUnlocked = unlocked.contains(id);
                  return Opacity(
                    opacity: isUnlocked ? 1 : 0.35,
                    child: Card(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(id, textAlign: TextAlign.center),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
