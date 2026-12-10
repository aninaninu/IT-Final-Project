import 'package:flutter/material.dart';

import '../theme/app_colours.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = 'Summer';
  String bio = 'Exploring the world, one quest at a time ✨';

  final int level = 12;
  final int completedQuests = 18;
  final int streak = 7;
  final int earnedXp = 2450;
  final int targetXp = 5000;

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: userName);
    final bioController = TextEditingController(text: bio);

    final updated = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.cream,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: AppColors.maroon, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                maxLength: 30,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: bioController,
                maxLength: 100,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Bio'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel', style: TextStyle(color: AppColors.maroon)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.sunsetOrange),
            onPressed: () {
              if (nameController.text.trim().isEmpty) return;
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (updated == true && mounted) {
      setState(() {
        userName = nameController.text.trim();
        bio = bioController.text.trim();
      });
    }

    nameController.dispose();
    bioController.dispose();
  }

  Widget _statCard(String value, String label, Color accentColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.sand, width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w900,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.maroon,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _achievement(IconData icon, String title, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 1.5),
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: iconColor.withAlpha(45),
              child: Icon(icon, size: 26, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.maroon,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        centerTitle: true,
        title: const Text(
          'My Profile',
          style: TextStyle(color: AppColors.maroon, fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.maroon),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: AppColors.sunsetGradient,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 42,
                      backgroundColor: AppColors.sand,
                      child: Icon(Icons.person_outline, size: 46, color: AppColors.maroon),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w900,
                      color: AppColors.maroon,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    bio,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12, color: AppColors.gray),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.oceanBlue,
                      side: const BorderSide(color: AppColors.oceanBlue, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: _editProfile,
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    label: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      _statCard('$level', 'Level', AppColors.oceanBlue),
                      const SizedBox(width: 10),
                      _statCard('$completedQuests', 'Quests', AppColors.sunsetOrange),
                      const SizedBox(width: 10),
                      _statCard('$streak', 'Day Streak', AppColors.sunsetPink),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.sand, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your XP Progress',
                              style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.maroon),
                            ),
                            Text(
                              '$earnedXp / $targetXp XP',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.oceanBlue),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: earnedXp / targetXp,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(8),
                          backgroundColor: AppColors.sand.withAlpha(110),
                          color: AppColors.sunsetOrange,
                        ),
                        const SizedBox(height: 9),
                        const Text(
                          'Keep completing quests to level up!',
                          style: TextStyle(fontSize: 11, color: AppColors.gray),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Achievements',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _achievement(Icons.wb_sunny_rounded, 'Early Riser', AppColors.sunsetOrange),
                      const SizedBox(width: 10),
                      _achievement(Icons.local_fire_department_rounded, '7-Day Streak', AppColors.sunsetPink),
                      const SizedBox(width: 10),
                      _achievement(Icons.surfing_rounded, 'Beach Explorer', AppColors.oceanBlue),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
