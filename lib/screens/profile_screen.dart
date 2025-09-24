import 'package:flutter/material.dart';
import '../widgets/shared_bottom_nav.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool darkMode = false; // Phase 3 will bind to Firestore
  int points = 0;
  int streak = 0;
  String? avatarUrl; // Phase 4: Firebase Storage upload

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 3),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 44,
              backgroundImage: (avatarUrl != null && avatarUrl!.isNotEmpty) ? NetworkImage(avatarUrl!) : null,
              child: (avatarUrl == null || avatarUrl!.isEmpty) ? const Icon(Icons.camera_alt) : null,
            ),
            const SizedBox(height: 16),
            ListTile(title: Text('Points: $points'), subtitle: Text('Current streak: $streak days')),
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: darkMode,
              onChanged: (v) => setState(() => darkMode = v), // Phase 3: persist to Firestore
            ),
          ],
        ),
      ),
    );
  }
}
