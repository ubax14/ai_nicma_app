import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  // Waxaan u baahanahay variables u gaar ah Switch-yada
  bool _attendanceAlerts = true;
  bool _assignmentReminders = true;
  bool _systemUpdates = false;
  bool _emailNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Notifications", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6200EE),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFF6200EE),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text("Notification Preferences", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Text("Choose what notifications you want to receive.", style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 30),

                _buildSwitchTile(
                  "Attendance Alerts", 
                  "Get notified when a class starts", 
                  _attendanceAlerts, 
                  (val) => setState(() => _attendanceAlerts = val)
                ),
                _buildSwitchTile(
                  "Assignment Reminders", 
                  "Notifications for pending assignments", 
                  _assignmentReminders, 
                  (val) => setState(() => _assignmentReminders = val)
                ),
                _buildSwitchTile(
                  "System Updates", 
                  "New features and app updates", 
                  _systemUpdates, 
                  (val) => setState(() => _systemUpdates = val)
                ),
                _buildSwitchTile(
                  "Email Notifications", 
                  "Receive summary via email", 
                  _emailNotifications, 
                  (val) => setState(() => _emailNotifications = val)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: Switch(
          value: value,
          activeColor: const Color(0xFF6200EE),
          onChanged: onChanged,
        ),
      ),
    );
  }
}