import 'package:flutter/material.dart';
import 'help_center_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Edit Profile"),
            onTap: () {
              // TODO: Navigate to profile edit screen
            },
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notification Preferences"),
            onTap: () {
              // TODO: Toggle notification settings
            },
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text("Security Settings"),
            onTap: () {
              // TODO: Add biometric or password change
            },
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text("Help Center"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HelpCenterScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("Logout"),
            onTap: () {
              // TODO: Implement logout functionality
            },
          ),
          SizedBox(height: 40),

          // 🔹 Button to go to Settings (can be reused elsewhere)
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
            icon: Icon(Icons.settings),
            label: Text("Go to Settings"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[800],
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
