import 'package:flutter/material.dart';

class SharedBottomNav extends StatelessWidget {
  final int currentIndex;
  const SharedBottomNav({super.key, required this.currentIndex});

  void _go(BuildContext ctx, int idx) {
    switch (idx) {
      case 0:
        Navigator.pushReplacementNamed(ctx, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(ctx, '/activities');
        break;
      case 2:
        Navigator.pushReplacementNamed(ctx, '/rewards');
        break;
      case 3:
        Navigator.pushReplacementNamed(ctx, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (i) => _go(context, i),
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.mood), label: 'Activities'),
        BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Rewards'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
