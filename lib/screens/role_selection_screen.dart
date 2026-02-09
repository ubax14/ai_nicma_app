import 'package:ai_nicma_app/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0000FF), // Buluugga Figma-gaaga
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Badhanka Back-ga ee geesta bidix (Back Arrow)
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.reply, color: Colors.white, size: 35),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 40),
              // Logo-ka yar
              Image.asset(
                'assets/images/log.png',
                width: 200,
              ),
              const SizedBox(height: 10),
              // Qoraalka "Continue as"
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Continue as",
                  style: GoogleFonts.poppins(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Badhamada Roles-ka (Student, Teacher, Admin)
              _buildRoleButton(
                context,
                title: "Student",
                icon: Icons.school,
              // Student Button
onTap: () {
  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen(role: "Student")));
},


           ),
              const SizedBox(height: 20),
              _buildRoleButton(
                context,
                title: "Teacher",
                icon: Icons.person_search,
               // Teacher Button
onTap: () {
  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen(role: "Teacher")));
},
              ),
              const SizedBox(height: 20),
              _buildRoleButton(
                context,
                title: "Admin",
                icon: Icons.admin_panel_settings,
                // Admin Button
onTap: () {
  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen(role: "Admin")));
},
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget-ka Badhamada loo dhisay sidii Figma
  Widget _buildRoleButton(BuildContext context,
      {required String title, required IconData icon, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 65,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white, // Midabka caddaanka ah
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35), // Geesaha aad u wareegsan
          ),
          elevation: 0,
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Icon(icon, color: const Color(0xFF0000FF), size: 30),
            const SizedBox(width: 20),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A237E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}