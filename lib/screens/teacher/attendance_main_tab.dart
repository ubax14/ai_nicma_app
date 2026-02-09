import 'package:ai_nicma_app/screens/teacher/attendance_history_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/class_service.dart';
import '../../models/class_model.dart'; // Hubi inuu kanina jiro

class AttendanceMainTab extends StatelessWidget {
  final String teacherSubject;

  const AttendanceMainTab({super.key, required this.teacherSubject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text("Attendance Records", 
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<List<ClassModel>>(
        future: ClassService().getClassesBySubject(teacherSubject),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No classes found."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final cls = snapshot.data![index];
              return _buildClassCard(context, cls);
            },
          );
        },
      ),
    );
  }

  Widget _buildClassCard(BuildContext context, ClassModel cls) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: Colors.purple.withOpacity(0.1),
          child: const Icon(Icons.history, color: Colors.purple),
        ),
        title: Text(cls.className, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        subtitle: const Text("Tap to view history"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
       onTap: () {
        // --- HALKAN AYAA WAX KA DHIMANAYEEN ---
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AttendanceHistoryScreen(
              classId: cls.id,
              className: cls.className,
            ),
          ),
        );
      },
      ),
    );
  }
}