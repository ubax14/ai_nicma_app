import 'package:ai_nicma_app/screens/admin/classes_screen.dart';
import 'package:ai_nicma_app/screens/admin/messages_screen.dart';
import 'package:ai_nicma_app/screens/admin/profile_screen.dart';
import 'package:ai_nicma_app/services/class_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'students_screen.dart'; // Hubi inuu import-kan jiro

class AdminDashboard extends StatefulWidget {
  
  final Map<String, dynamic> userData;
  
  const AdminDashboard({super.key, required this.userData});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  
  
  // 1. Variable-kan ayaa xajinaya halka aan joogno
  int _selectedIndex = 0;
final ClassService _classService = ClassService();
  // 2. Function-kan ayaa kala beddelaya boggaga body-ga
  Widget _getSelectedPage() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeContent(); // Bogga hadda kuu muuqda
      case 1:
        return const StudentsScreen(); // Bogga Yusra
        case 2:
        return const ClassesScreen();
         case 3:
        return const MessagesScreen();
      case 4:
  return ProfileScreen(userData: widget.userData);
       
      default:
        return Center(child: Text("Page Index: $_selectedIndex"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      // 3. Body-gu hadda waa dynamic
      body: _getSelectedPage(), 
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- Kani waa Code-kaagii Home-ka (Loo saaray function gaar ah) ---
 // 2. Beddel _buildHomeContent si uu u isticmaalo FutureBuilder
Widget _buildHomeContent() {
  return Column(
    children: [
      _buildHeader(),
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // 📊 Qaybta Stats-ka oo Dynamic ah
              FutureBuilder<Map<String, int>>(
                future: _getAdminStats(), // Function aan hoos ku qori doono
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: LinearProgressIndicator(color: Color(0xFF6200EE)));
                  }
                  
                  final stats = snapshot.data ?? {'students': 0, 'teachers': 0, 'classes': 0};

                  return Column(
                    children: [
                      Row(
                        children: [
                          _buildStatCard("${stats['students']}", "Total Students", Icons.people_alt, const Color(0xFF6200EE)),
                          const SizedBox(width: 15),
                          _buildStatCard("${stats['teachers']}", "Total Teachers", Icons.person, const Color(0xFF6200EE)),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          _buildStatCard("${stats['classes']}", "Classes", Icons.chrome_reader_mode, const Color(0xFF6200EE)),
                          const SizedBox(width: 15),
                          _buildStatCard("History", "Attendance", Icons.calendar_month, const Color(0xFF6200EE)),
                        ],
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),
              Text(
                "Recent Activities",
                style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 15),
              // Activity-ga hadda waa static, laakiin waad ka soo qaadi kartaa database hadhow
              _buildActivityItem("Attendance Report Ready", "Just now", Icons.notifications_active),
              _buildActivityItem("Ali C/kariin was added to Grade Form one  A", "2 hours ago", Icons.notifications_active),
              _buildActivityItem("Grade Form One A students ready", "1 day ago", Icons.notifications_active),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    ],
  );
}
  // --- UI Components (sidii ay ahaayeen) ---

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 25, right: 25, bottom: 30),
      decoration: const BoxDecoration(
        color: Color(0xFF6200EE),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(35), bottomRight: Radius.circular(35)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello, ${widget.userData['fullName'].split(' ')[0]}", // Halkan 'widget.' ayaa lagu daray
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text("Welcome back!", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 16)),
            ],
          ),
          const CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }

  // Code-ka _buildStatCard iyo _buildActivityItem sidooda u daa (Copy-Paste)
  Widget _buildStatCard(String value, String title, IconData icon, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 8))],
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 32),
            const SizedBox(height: 12),
            Text(value, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text(title, textAlign: TextAlign.center, style: GoogleFonts.poppins(color: Colors.grey.shade500, fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.notifications_active, color: Colors.amber, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87)),
                Text(time, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: const Color.fromARGB(255, 139, 73, 232),
      currentIndex: _selectedIndex, // 4. Muuji halka la joogo
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white.withOpacity(0.5),
      onTap: (index) {
        // 5. Marka la riixo batoonka, badal bogga
        setState(() {
          _selectedIndex = index;
        });
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.school_outlined), label: "Students"),
        BottomNavigationBarItem(icon: Icon(Icons.class_outlined), label: "Classes"),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Messages"),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
      ],
    );
  }
  // 3. Function-kan ku dar dhamaadka Class-ka si uu xogta u keeno
Future<Map<String, int>> _getAdminStats() async {

  return await _classService.getAdminDashboardStats();
}
}