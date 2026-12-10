import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BlockedApp {
  String name;

  BlockedApp({required this.name});

  Map<String, dynamic> toJson() => {'name': name};

  factory BlockedApp.fromJson(Map<String, dynamic> json) {
    return BlockedApp(name: json['name']);
  }
}

class BlockedAppsScreen extends StatefulWidget {
  const BlockedAppsScreen({super.key});

  @override
  State<BlockedAppsScreen> createState() => _BlockedAppsScreenState();
}

class _BlockedAppsScreenState extends State<BlockedAppsScreen> {
  List<BlockedApp> apps = [];

  @override
  void initState() {
    super.initState();
    _loadApps();
  }

  // READ: Load saved apps when screen starts or refreshes
  Future<void> _loadApps() async {
    final prefs = await SharedPreferences.getInstance();
    final String? appsJson = prefs.getString('bloc ked_apps_list');
    if (appsJson != null) {
      final List<dynamic> decoded = jsonDecode(appsJson);
      setState(() {
        apps = decoded.map((item) => BlockedApp.fromJson(item)).toList();
      });
    }
  }

  // SAVE: Save current list to local storage
  Future<void> _saveApps() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(apps.map((app) => app.toJson()).toList());
    await prefs.setString('blocked_apps_list', encoded);
  }

  // CREATE & UPDATE
  void _showAppDialog({int? index}) {
    final bool isEditing = index != null;
    final TextEditingController controller = TextEditingController(
      text: isEditing ? apps[index].name : '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEditing ? 'Edit Blocked App' : 'Add Blocked App'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Enter app name'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final appName = controller.text.trim();
                if (appName.isNotEmpty) {
                  setState(() {
                    if (isEditing) {
                      // UPDATE
                      apps[index].name = appName;
                    } else {
                      // CREATE
                      apps.add(BlockedApp(name: appName));
                    }
                  });
                  _saveApps();
                  Navigator.pop(context);
                }
              },
              child: Text(isEditing ? 'Update' : 'Add'),
            ),
          ],
        );
      },
    );
  }

  // DELETE
  void _deleteApp(int index) {
    final removedApp = apps[index].name;
    setState(() {
      apps.removeAt(index);
    });
    _saveApps();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$removedApp removed')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blocked Apps'),
      ),
      body: apps.isEmpty
          ? const Center(child: Text('No blocked apps yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: apps.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(apps[index].name),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _showAppDialog(index: index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteApp(index),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAppDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
