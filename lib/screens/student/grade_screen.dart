import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GradeScreen extends StatelessWidget {
  const GradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Xogtaan waa mid tusaale ah (Mock Data) oo waafaqsan design-ka
    final List<Map<String, dynamic>> grades = [
      {"subject": "Math", "score": 95, "grade": "A+", "color": Colors.blue},
      {"subject": "English", "score": 88, "grade": "A", "color": Colors.indigo},
      {"subject": "Physics", "score": 82, "grade": "B+", "color": Colors.orange},
      {"subject": "Islamic", "score": 98, "grade": "A+", "color": Colors.green},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Academic Results", 
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // GPA Summary Header
            _buildGPAHeader(),
            
            const SizedBox(height: 30),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Subject Grades", 
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Semester 1", style: TextStyle(color: Colors.grey)),
              ],
            ),
            
            const SizedBox(height: 15),

            // Liiska maaddooyinka iyo dhibcaha
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: grades.length,
              itemBuilder: (context, index) {
                final item = grades[index];
                return _buildGradeItem(item['subject'], item['score'], item['grade'], item['color']);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGPAHeader() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF6200EE), Color(0xFFBB86FC)]),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 15)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Current GPA", style: TextStyle(color: Colors.white70, fontSize: 16)),
              Text("3.8 / 4.0", 
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
            child: const Text("PASS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildGradeItem(String title, int score, String grade, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            height: 50, width: 50,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
            child: Center(child: Text(grade, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18))),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                const Text("Final Examination", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text("$score%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87)),
        ],
      ),
    );
  }
}