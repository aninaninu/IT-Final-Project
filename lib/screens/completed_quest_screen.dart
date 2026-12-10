import 'package:flutter/material.dart';
import '../theme/app_colours.dart';

class CompletedQuestsScreen extends StatelessWidget {
  const CompletedQuestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quests = [
      {'title': 'Morning Walk', 'xp': '100 XP', 'date': 'Today'},
      {'title': 'Digital Detox', 'xp': '200 XP', 'date': 'Yesterday'},
      {'title': 'Meet a Friend', 'xp': '150 XP', 'date': 'Oct 28'},
    ];

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Completed Quests')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Your Achievements',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.maroon,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Look how far you have come!',
            style: TextStyle(color: AppColors.gray),
          ),
          const SizedBox(height: 20),
          ...quests.map(
            (quest) => Card(
              color: AppColors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.skyBlue.withAlpha(70),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.oceanBlue,
                  ),
                ),
                title: Text(
                  quest['title']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.maroon,
                  ),
                ),
                subtitle: Text(
                  quest['date']!,
                  style: const TextStyle(color: AppColors.gray),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.sunYellow.withAlpha(75),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '+${quest['xp']}',
                    style: const TextStyle(
                      color: AppColors.maroon,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

