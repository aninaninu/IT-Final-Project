import 'package:flutter/material.dart';

import '../theme/app_colours.dart';
import 'quest_in_progress_screen.dart';

class QuestSelectionScreen extends StatefulWidget {
  const QuestSelectionScreen({super.key});

  @override
  State<QuestSelectionScreen> createState() => _QuestSelectionScreenState();
}

class _QuestSelectionScreenState extends State<QuestSelectionScreen> {
  final TextEditingController _nameController = TextEditingController();

  String selectedMode = 'Solo Mode';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _startQuest() {
    final userName = _nameController.text.trim();

    if (userName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.sunsetPink,
          content: Text(
            'Please enter your name to start!',
            style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            QuestInProgressScreen(userName: userName, mode: selectedMode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Choose Your Path')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Choose Your Path',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: AppColors.maroon,
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _nameController,
              style: const TextStyle(color: AppColors.maroon),
              decoration: InputDecoration(
                labelText: 'Your Name',
                labelStyle: const TextStyle(color: AppColors.maroon),
                filled: true,
                fillColor: AppColors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.sand, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide:
                      const BorderSide(color: AppColors.oceanBlue, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedMode == 'Solo Mode'
                          ? AppColors.oceanBlue
                          : AppColors.white,
                      foregroundColor: selectedMode == 'Solo Mode'
                          ? AppColors.white
                          : AppColors.maroon,
                      side: BorderSide(
                        color: selectedMode == 'Solo Mode'
                            ? AppColors.oceanBlue
                            : AppColors.sand,
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        selectedMode = 'Solo Mode';
                      });
                    },
                    child: const Text(
                      'Solo Mode',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedMode == 'Friendship Mode'
                          ? AppColors.oceanBlue
                          : AppColors.white,
                      foregroundColor: selectedMode == 'Friendship Mode'
                          ? AppColors.white
                          : AppColors.maroon,
                      side: BorderSide(
                        color: selectedMode == 'Friendship Mode'
                            ? AppColors.oceanBlue
                            : AppColors.sand,
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        selectedMode = 'Friendship Mode';
                      });
                    },
                    child: const Text(
                      'Friendship Mode',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text(
              'SELECT A LEVEL',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
                color: AppColors.maroon,
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  final level = index + 1;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.sunYellow.withAlpha(70),
                        child: const Icon(
                          Icons.wb_sunny_rounded,
                          color: AppColors.sunsetOrange,
                        ),
                      ),
                      title: Text(
                        'Quest Level $level',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.maroon,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.sunYellow.withAlpha(60),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '+${100 * level} XP',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.maroon,
                          ),
                        ),
                      ),
                      onTap: _startQuest,
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.sunsetOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _startQuest,
                child: const Text(
                  'Start Quest',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
