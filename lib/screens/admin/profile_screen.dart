import 'package:ai_nicma_app/screens/admin/admin_profile_settings.dart';
import 'package:ai_nicma_app/screens/admin/dmin_privacy_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData; // Xogta halkan ayay ku jirtaa

  const ProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    // Waxaan ka soo saaraynaa xogta variable-ka 'userData'
    String fullName = userData['fullName'] ?? "Admin User";
    String email = userData['email'] ?? "admin@al-nicma.com";

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        children: [
          // 1. QAYBTA SARE (Header & Profile Card)
          SizedBox(
            height: 320,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6200EE),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Text(
                          "Profile",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 130,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 45,
                          backgroundColor: Color(0xFFF1F1F1),
                          backgroundImage: AssetImage('assets/images/admin_profile.png'),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          fullName, // Magaca Admin-ka hadda login-ka ah
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          email, // Email-ka Admin-ka hadda login-ka ah
                          style: GoogleFonts.poppins(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 2. QAYBTA BATOOMADA (General Settings)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "General",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                
                _buildOption(
                  context,
                  icon: Icons.person_outline,
                  title: "Profile Settings",
                  subtitle: "Update and modify your profile",
                  color: const Color(0xFF6200EE),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminProfileSettings(
                          // ✅ SAXIDDA: Waxaan isticmaalaynaa fullName iyo email-kii aan kor ku qeexnay
                          currentName: fullName, 
                          currentEmail: email,
                        ),
                      ),
                    );
                  },
                ),
                _buildOption(
                  context,
                  icon: Icons.lock_outline,
                  title: "Privacy",
                  subtitle: "Change your password",
                  color: const Color(0xFF6200EE),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminPrivacyScreen(),
                      ),
                    );
                  },
                ),
                _buildOption(
                  context,
                  icon: Icons.notifications_none_outlined,
                  title: "Notifications",
                  subtitle: "Change your notification settings",
                  color: const Color(0xFF6200EE),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminPrivacyScreen(),
                      ),
                    );
                  },
                ),
                
                const Divider(height: 40),

                _buildOption(
                  context,
                  icon: Icons.logout,
                  title: "Log Out",
                  subtitle: "Exit from your account",
                  color: Colors.red,
                  onTap: () {
               Navigator.push(
                context,
              MaterialPageRoute(builder: (context) => const AdminPrivacyScreen()),
              );
              },
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(BuildContext context, {
    required IconData icon, 
    required String title, 
    required String subtitle, 
    required Color color, 
    required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withOpacity(0.1)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}