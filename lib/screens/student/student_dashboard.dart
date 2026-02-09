
import 'package:ai_nicma_app/screens/admin/profile_screen.dart';
import 'package:ai_nicma_app/screens/student/attendance_screen.dart';
import 'package:ai_nicma_app/screens/student/grade_screen.dart';
import 'package:ai_nicma_app/screens/student/subject_detail_screen.dart';
import 'package:ai_nicma_app/services/student_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentDashboard extends StatefulWidget {
  final dynamic userData; 
  const StudentDashboard({super.key, this.userData});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final StudentService _studentService = StudentService();
  int _selectedIndex = 0;

  Widget _buildHomeContent() {
    final String sId = (widget.userData['id'] ?? "").toString();
    final String cId = (widget.userData['classId'] ?? "").toString();

    return FutureBuilder<Map<String, dynamic>>(
      future: _studentService.fetchFullStudentData(sId, cId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Waxaan halkan ka helaynaa 4-ta maaddo
        final List subjects = snapshot.data?['subjects'] ?? [];
        final String attendance = snapshot.data?['attendance'] ?? "0";
        final String gpa = snapshot.data?['gpa'] ?? "0.0";

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildModernHeader(widget.userData['fullName'] ?? "Ali Student"),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 25),
                    
                    // Stat Cards (Attendance, Subjects, GPA)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatCard("$attendance%", "Attendance", Icons.check_circle, Colors.blue),
                        _buildStatCard("${subjects.length}", "Subjects", Icons.menu_book, Colors.indigo),
                        _buildStatCard(gpa, "GPA", Icons.auto_graph, Colors.deepPurple),
                      ],
                    ),

                    const SizedBox(height: 35),
                    Text("My Subjects", 
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
                    const SizedBox(height: 15),

                    // ✅ HALKAN WAAYE ITEMBUILDER-KA AAD RAADINAYSAY
                    subjects.isEmpty 
                      ? const Center(child: Text("Maaddooyin lama helin. Hubi Database-ka."))
                      :  ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        // 1. Maadaama database-kaagu yahay String (Math, English...)
        // Waxaan u beddeleynaa magaca maaddada mid la akhrin karo
        final String subjectName = subjects[index].toString(); 

        // 2. Waxaan u soo celinaynaa Widget-ka dhisaya safka maaddada
        return _buildSubjectItem(
          subjectName,                       // Tusaale: "Math"
          "MR .Mohamed Warsame",            // Macallinka
          _getIconForSubject(index),        // Icon-ka maaddada
        );
      },
    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      _buildHomeContent(), 
      const AttendanceScreen(),
      const GradeScreen(),
      const SubjectDetailScreen(),
     ProfileScreen(userData: widget.userData),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: _pages[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- UI WIDGETS (Header, Card, Item) ---

  Widget _buildModernHeader(String name) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 25, right: 25, bottom: 40),
      decoration: const BoxDecoration(
        color: Color(0xFF6200EE), // Midabka Aisha Design-keeda
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello, $name", 
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis, maxLines: 1),
                const Text("Welcome back!", style: TextStyle(color: Colors.white70, fontSize: 16)),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 28, 
            backgroundColor: Colors.white24, 
            child: Icon(Icons.person, color: Colors.white, size: 30)
          )
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, Color color) {
    return Container(
      width: (MediaQuery.of(context).size.width - 60) / 3,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSubjectItem(String title, String teacher, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
            child: Icon(icon, color: Colors.indigo, size: 26),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(teacher, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }

  IconData _getIconForSubject(int index) {
    List<IconData> icons = [Icons.calculate, Icons.biotech, Icons.history_edu, Icons.language, Icons.science];
    return icons[index % icons.length];
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF6200EE),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Attendance"),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Grade"),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Subject"),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
      ],
    );
  }
}