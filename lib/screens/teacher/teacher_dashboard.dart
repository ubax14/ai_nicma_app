import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'teacher_attendance_screen.dart'; 
import '../../services/class_service.dart';
import '../../models/class_model.dart'; 

class TeacherDashboard extends StatefulWidget {
  final Map<String, dynamic> userData;

  const TeacherDashboard({super.key, required this.userData});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int totalStudentsCount = 0;

  @override
  Widget build(BuildContext context) {
    String teacherName = widget.userData['fullName'] ?? "Teacher";
    String teacherSubject = widget.userData['subject'] ?? "Math";

   
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildHeader(teacherName),
        
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.1,
            children: [
              _buildStatCard("Total Students", totalStudentsCount.toString(), Icons.people_rounded, Colors.blue),
              _buildStatCard("My Subject", teacherSubject, Icons.menu_book_rounded, Colors.orange),
              _buildStatCard("Assignments", "6", Icons.assignment_turned_in_rounded, Colors.green),
              _buildStatCard("Attendance", "Today", Icons.calendar_today_rounded, Colors.purple),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          child: Text("My Classes ($teacherSubject)", 
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
        ),

        FutureBuilder<List<ClassModel>>(
          future: ClassService().getClassesBySubject(teacherSubject),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFF6200EE)));
            } 
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No classes found."));
            }

            final classes = snapshot.data!;
            
            // Xisaabi wadarta ardayda
            WidgetsBinding.instance.addPostFrameCallback((_) {
              int count = 0;
              for (var cls in classes) count += cls.numberOfStudents;
              if (totalStudentsCount != count) {
                if (mounted) setState(() => totalStudentsCount = count);
              }
            });

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: classes.length,
              itemBuilder: (context, index) {
                final cls = classes[index];
                return _buildClassItem(context, cls.className, teacherSubject, "${cls.numberOfStudents} Students", cls.id);
              },
            );
          },
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // --- UI COMPONENTS (Sidoodii weeye) ---

  Widget _buildHeader(String name) {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 25, right: 25, bottom: 30),
      decoration: const BoxDecoration(
        color: Color(0xFF6200EE),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hello, $name", style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const Text("Welcome Back!", style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
          const CircleAvatar(radius: 25, backgroundColor: Colors.white24, child: Icon(Icons.person, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClassItem(BuildContext context, String name, String subject, String count, String classId) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text("$subject • $count", style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => TeacherAttendanceScreen(className: name, classId: classId)
              ));
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6200EE), shape: const StadiumBorder()),
            child: const Text("Take Attendance", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}