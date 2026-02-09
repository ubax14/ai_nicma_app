import 'package:flutter/material.dart';
import 'student_dashboard.dart';

class StudentMainWrapper extends StatefulWidget {
  const StudentMainWrapper({super.key});

  @override
  State<StudentMainWrapper> createState() => _StudentMainWrapperState();
}

class _StudentMainWrapperState extends State<StudentMainWrapper> {
  int _selectedIndex = 0;

  // Liiska bogagga
  final List<Widget> _screens = [
    const StudentDashboard(), // Index 0
    const Center(child: Text("Attendance Screen")),
    const Center(child: Text("Grades Screen")),
    const Center(child: Text("Subjects Detail")),
    const Center(child: Text("Profile Screen")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ Kani waa Scaffold-ka dhabta ah ee leh Navigation-ka
      body: _screens[_selectedIndex], 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6200EE), // Midabka Figma
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Attendance"),
          BottomNavigationBarItem(icon: Icon(Icons.analytics_outlined), label: "Grade"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Sub Detail"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}