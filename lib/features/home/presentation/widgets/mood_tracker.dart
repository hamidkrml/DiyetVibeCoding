import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class MoodTracker extends StatelessWidget {
  final String selectedMood;
  final Function(String) onMoodSelected;

  const MoodTracker({
    super.key,
    required this.selectedMood,
    required this.onMoodSelected,
  });

  final List<String> moods = const ['Happy', 'Calm', 'Relax', 'Focused'];
  // Using simple emojis for now
  final Map<String, String> moodEmojis = const {
    'Happy': '😊',
    'Calm': '😌',
    'Relax': '😴',
    'Focused': '🤔',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: moods.map((mood) {
            final isSelected = selectedMood == mood;
            return GestureDetector(
              onTap: () => onMoodSelected(mood),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  moodEmojis[mood] ?? '😐',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
