import 'package:flutter/material.dart';
import '../widgets/shared_bottom_nav.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  static const moods = [
    {'label': 'Happy', 'points': 10},
    {'label': 'Calm', 'points': 8},
    {'label': 'Content', 'points': 7},
    {'label': 'Okay', 'points': 5},
    {'label': 'Motivated', 'points': 9},
    {'label': 'Frustrated', 'points': 4},
    {'label': 'Anxious', 'points': 3},
    {'label': 'Sad', 'points': 2},
    {'label': 'Angry', 'points': 2},
  ];

  void _tapMood(BuildContext context, Map<String, Object> m) {
    // Phase 3: create checkIn doc, update points/streak, compute level, send notif
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Checked in: ${m['label']} (+${m['points']})')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How are you feeling?')),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 1),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: moods.map((m) {
            return ElevatedButton(
              onPressed: () => _tapMood(context, m),
              child: Text('${m['label']} (+${m['points']})'),
            );
          }).toList(),
        ),
      ),
    );
  }
}
