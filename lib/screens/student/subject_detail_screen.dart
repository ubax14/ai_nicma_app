import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubjectDetailScreen extends StatefulWidget {
  const SubjectDetailScreen({super.key});

  @override
  State<SubjectDetailScreen> createState() => _SubjectDetailScreenState();
}

class _SubjectDetailScreenState extends State<SubjectDetailScreen> {
  String activeTab = "Overview"; // Tab-ka bilowga ah

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.undo, color: Colors.deepOrange),
        title: Text("Mathmatics", 
          style: GoogleFonts.poppins(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Macallinka dhiga
            _buildTeacherInfo(),
            const SizedBox(height: 25),
            
            // Tabs-ka isbedbeddelaya
            Row(
              children: [
                _buildTabButton("Overview"),
                _buildTabButton("Homework"),
                _buildTabButton("Materials"),
              ],
            ),
            
            const SizedBox(height: 25),
            
            // ✅ HALKAN AYAA LAGU SAXAY: Content-ka hadda wuu muuqanayaa
            _buildTabContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    if (activeTab == "Overview") {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Assignments", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildAssignmentItem("HomeWork #5", "JAN 20, 2026", "Pending", Colors.greenAccent),
          _buildAssignmentItem("Chapter 5 Exercise", "JAN 22, 2026", "Submitted", Colors.blueAccent),
          
          const SizedBox(height: 25),
          
          Text("Exam Dates", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          _buildExamItem("Midterm Exam", "Feb 22, 2026", "Midexam"),
          _buildExamItem("Final Exam", "May 22, 2026", "Finexam"),
        ],
      );
    } else if (activeTab == "Homework") {
      return Column(
        children: [
          _buildAssignmentItem("Calculus Quiz", "JAN 28, 2026", "Pending", Colors.orange),
        ],
      );
    } else {
      return const Center(child: Text("No Materials Available Yet."));
    }
  }

  // --- UI Components (Same as Design) ---

  Widget _buildTeacherInfo() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.deepOrange.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(Icons.calculate_outlined, color: Colors.indigo, size: 40),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("MR .Ilyaas Abdi Yousuf", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
              const Text("Grade 9", style: TextStyle(color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTabButton(String label) {
    bool isActive = activeTab == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => activeTab = label),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF6200EE) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
          ),
          child: Center(
            child: Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.grey, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildAssignmentItem(String title, String date, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
          )
        ],
      ),
    );
  }

  Widget _buildExamItem(String title, String date, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.deepOrange.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_month, color: Colors.indigo, size: 35),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(type, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ])),
          Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}