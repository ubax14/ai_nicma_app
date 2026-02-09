// import 'package:flutter/material.dart';
// import 'teacher_dashboard.dart';
// import 'attendance_main_tab.dart'; // Hubi inuu import-kan jiro

// class TeacherMainWrapper extends StatefulWidget {
//   final Map<String, dynamic> userData;
//   const TeacherMainWrapper({super.key, required this.userData});

//   @override
//   State<TeacherMainWrapper> createState() => _TeacherMainWrapperState();
// }

// class _TeacherMainWrapperState extends State<TeacherMainWrapper> {
//   int _selectedIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     String teacherSubject = widget.userData['subject'] ?? "Math";

//     // Liiska boggaga - Halkan ayaan ku xiraynaa AttendanceMainTab
//     final List<Widget> _pages = [
//       TeacherDashboard(userData: widget.userData), 
//       AttendanceMainTab(teacherSubject: teacherSubject), // Halkan ku dar bogga History-ga
//       const Center(child: Text("Classes Page")),
//       const Center(child: Text("Profile Page")),
//     ];

//     return Scaffold(
//       body: IndexedStack( // IndexedStack waxay dhowrtaa xogta boggaga markaad kala gooshayso
//         index: _selectedIndex,
//         children: _pages,
//       ),
//       bottomNavigationBar: Container(
//         decoration: const BoxDecoration(
//           borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
//           boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
//         ),
//         child: ClipRRect(
//           borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
//           child: BottomNavigationBar(
//             currentIndex: _selectedIndex,
//             onTap: (index) => setState(() => _selectedIndex = index),
//             type: BottomNavigationBarType.fixed,
//             selectedItemColor: const Color(0xFF6200EE),
//             unselectedItemColor: Colors.grey,
//             items: const [
//               BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "Home"),
//               BottomNavigationBarItem(icon: Icon(Icons.calendar_month_rounded), label: "Attendance"),
//               BottomNavigationBarItem(icon: Icon(Icons.book_rounded), label: "Classes"),
//               BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:ai_nicma_app/screens/teacher/teacher_class_screen.dart';
import 'package:ai_nicma_app/screens/teacher/teacher_profile_screen.dart';
import 'package:flutter/material.dart';
import 'teacher_dashboard.dart';
import 'attendance_main_tab.dart';
 // Hubi in magaca file-ka uu sax yahay

class TeacherMainWrapper extends StatefulWidget {
  
  final Map<String, dynamic> userData;
  const TeacherMainWrapper({super.key, required this.userData});

  @override
  State<TeacherMainWrapper> createState() => _TeacherMainWrapperState();
}

class _TeacherMainWrapperState extends State<TeacherMainWrapper> {
  
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    
    // 1. Soo qaado xogta macallinka ee Login-ka ka timid
 String teacherSubject = widget.userData['subject'] ?? 
                         (widget.userData['subjects'] != null && widget.userData['subjects'].isNotEmpty 
                          ? widget.userData['subjects'][0] 
                          : ""); 

  print("DEBUG: Maadada macallinka waa: $teacherSubject");

    // 2. Liiska boggaga ee Navigation-ka hoose
    final List<Widget> _pages = [
      TeacherDashboard(userData: widget.userData), 
      AttendanceMainTab(teacherSubject: teacherSubject), 
      TeacherClassesScreen(userData: widget.userData), 
      TeacherProfileScreen(userData: widget.userData),// 👈 Hadda ma ahan "Center Text"
    ];

    return Scaffold(
      // IndexedStack waxay dhowrtaa halkii aad wax marinaysay (Scroll position)
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), 
            topRight: Radius.circular(30)
          ),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30), 
            topRight: Radius.circular(30)
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
            type: BottomNavigationBarType.fixed,
            selectedItemColor: const Color(0xFF6200EE),
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true, // Waxay ka dhigaysaa sidii Figma-da
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded), 
                label: "Home"
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month_rounded), 
                label: "Attendance"
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.book_rounded), 
                label: "Classes" //
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_rounded), 
                label: "Profile" //
              ),
            ],
          ),
        ),
      ),
    );
  }
}
