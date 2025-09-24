import 'package:flutter/material.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key, this.onBack});

  final VoidCallback? onBack;

  static const _feelings = [
    _FeelingChip('Happy', Color(0xFFFFEEA9)),
    _FeelingChip('Calm', Color(0xFFD7E9FF)),
    _FeelingChip('Content', Color(0xFFDCFCE7)),
    _FeelingChip('Sad', Color(0xFFFFE4D6)),
    _FeelingChip('Anxious', Color(0xFFE9D5FF)),
    _FeelingChip('Okay', Color(0xFFFFF7CC)),
    _FeelingChip('Frustrated', Color(0xFFDDEBFF)),
    _FeelingChip('Angry', Color(0xFFC8F7E0)),
    _FeelingChip('Motivated', Color(0xFFFFE1CC)),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () {
                if (onBack != null) {
                  onBack!();
                } else {
                  Navigator.of(context).maybePop();
                }
              },
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),
            const SizedBox(width: 4),
            const Text(
              'Activities',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1C1C1C),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'How are you feeling?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: _feelings
              .map(
                (feeling) => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: feeling.color,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    feeling.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1C1C),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _FeelingChip {
  const _FeelingChip(this.label, this.color);

  final String label;
  final Color color;
}
