import 'package:flutter/material.dart';

import '../theme/app_colours.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool soundEffects = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Preferences',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.maroon,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: AppColors.white,
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.notifications_outlined,
                    color: AppColors.oceanBlue,
                  ),
                  title: const Text(
                    'Notifications',
                    style: TextStyle(
                      color: AppColors.maroon,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  activeThumbColor: AppColors.sunsetOrange,
                  value: notifications,
                  onChanged: (value) {
                    setState(() => notifications = value);
                  },
                ),
                const Divider(height: 1, color: AppColors.sand),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.volume_up_outlined,
                    color: AppColors.oceanBlue,
                  ),
                  title: const Text(
                    'Sound Effects',
                    style: TextStyle(
                      color: AppColors.maroon,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  activeThumbColor: AppColors.sunsetOrange,
                  value: soundEffects,
                  onChanged: (value) {
                    setState(() => soundEffects = value);
                  },
                ),
                const Divider(height: 1, color: AppColors.sand),
                SwitchListTile(
                  secondary: const Icon(
                    Icons.dark_mode_outlined,
                    color: AppColors.oceanBlue,
                  ),
                  title: const Text(
                    'Dark Mode',
                    style: TextStyle(
                      color: AppColors.maroon,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  activeThumbColor: AppColors.sunsetOrange,
                  value: darkMode,
                  onChanged: (value) {
                    setState(() => darkMode = value);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
