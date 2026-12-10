import 'package:flutter/material.dart';
import '../theme/app_colours.dart';
import '../widgets/sunset_greeting_header.dart';
import 'blocked_apps_screen.dart';
import 'completed_quest_screen.dart';
import 'profile_screen.dart';
import 'quest_selection_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSoloMode = true;
  int points = 980;

  void _openScreen(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SunsetGreetingHeader(
                points: points,
                onAvatarTap: () => _openScreen(const ProfileScreen()),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.sand, width: 1.5),
                ),
                child: Row(
                  children: [
                    _buildModeTab('Solo Mode', true),
                    _buildModeTab('Friendship Mode', false),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 2,
                  itemBuilder: (context, index) => Container(
                    width: 155,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.skyBlue.withAlpha(65),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.skyBlue, width: 1.5),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.white,
                          child: Icon(
                            index == 0 ? Icons.wb_sunny_rounded : Icons.surfing_rounded,
                            size: 26,
                            color: AppColors.sunsetOrange,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...List.generate(3, (i) => Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Quest Level ${i + 1}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.maroon,
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _buildMenuItem(Icons.lock_rounded, 'Blocked Apps', AppColors.sunsetPink, () => _openScreen(const BlockedAppsScreen())),
              _buildMenuItem(Icons.history_rounded, 'Previous Quest', AppColors.sunsetOrange, () => _openScreen(const QuestSelectionScreen())),
              _buildMenuItem(Icons.camera_alt_rounded, 'Recent Memories', AppColors.oceanBlue, () => _openScreen(const ProfileScreen())),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.sunsetOrange,
        unselectedItemColor: AppColors.maroon.withAlpha(150),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: 'Quests'),
          BottomNavigationBarItem(icon: Icon(Icons.check_circle_rounded), label: 'Done'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
        onTap: (index) {
          if (index == 1) _openScreen(const QuestSelectionScreen());
          if (index == 2) _openScreen(const CompletedQuestsScreen());
          if (index == 3) _openScreen(const ProfileScreen());
        },
      ),
    );
  }

  Widget _buildModeTab(String title, bool isSolo) {
    final isActive = isSoloMode == isSolo;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => isSoloMode = isSolo),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.oceanBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isActive ? AppColors.white : AppColors.maroon,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, Color badgeColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 1.5),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: badgeColor.withAlpha(45),
              child: Icon(icon, size: 18, color: badgeColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.maroon),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.maroon),
          ],
        ),
      ),
    );
  }
}
