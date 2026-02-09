import 'package:ai_nicma_app/screens/teacher/change_password_screen.dart';
import 'package:ai_nicma_app/screens/teacher/notification_settings_screen.dart';
import 'package:flutter/material.dart';
// 🚨 HA ILAABIN INAAD SOO DARTO (IMPORT) BOGGA CUSUB:
import 'update_profile_screen.dart'; 

class TeacherProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData;
  const TeacherProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    String fullName = userData['fullName'] ?? "Teacher Name";
    String email = userData['email'] ?? "No Email";

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            height: 300,
            decoration: const BoxDecoration(
              color: Color(0xFF6200EE),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50)),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text("Profile", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 60,
                          backgroundColor: Color(0xFFF3E5F5),
                          child: Icon(Icons.person, size: 70, color: Color(0xFF6200EE)),
                        ),
                        const SizedBox(height: 15),
                        Text(fullName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                        const SizedBox(height: 5),
                        Text(email, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("General", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 15),
                        
                        // ✅ PROFILE SETTINGS (Hadda wuxuu u gudbayaa UpdateProfileScreen)
                        _buildSettingItem(
                          context,
                          Icons.manage_accounts_rounded,
                          "Profile Settings",
                          "Update and modify your profile",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UpdateProfileScreen(userData: userData),
                              ),
                            );
                          },
                        ),

                        // Privacy
                        _buildSettingItem(
                          context,
                          Icons.lock_outline_rounded,
                          "Privacy",
                          "Change your password",
                         () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChangePasswordScreen(),
                              ),
                            );
                          },
                        ),

                        // Notifications
                        _buildSettingItem(
                          context,
                          Icons.notifications_none_rounded,
                          "Notifications",
                          "Change your notification setting",
                            () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const  NotificationSettingsScreen(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        // Logout Button
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout, color: Colors.red),
                                SizedBox(width: 10),
                                Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: const Color(0xFF6200EE).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: const Color(0xFF6200EE)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Colors.grey),
      ),
    );
  }

}