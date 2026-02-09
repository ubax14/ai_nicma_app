import 'package:ai_nicma_app/screens/admin/add_class_screen.dart';
import 'package:ai_nicma_app/screens/admin/attendance_screen.dart';
import 'package:flutter/material.dart';
import '../../models/class_model.dart';
import '../../services/class_service.dart';

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({super.key});

  @override
State<ClassesScreen> createState() => _AdminClassesState();
}


class _AdminClassesState extends State<ClassesScreen> {
  String activeClassTab = "All";
  late Future<List<ClassModel>> futureClasses;

  @override
  void initState() {
    super.initState();
    futureClasses = ClassService().fetchClasses();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
    backgroundColor: const Color(0xFF6200EE),
    child: const Icon(Icons.add, color: Colors.white),
    onPressed: () {
      // 2. Marka la riixo wuxuu noo furayaa bogga AddClassScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddClassScreen()),
      ).then((value) {
        if (value == true) {
          // Haddii uu fasal soo daro, dib u cusboonaysii liiska
          setState(() {
            futureClasses = ClassService().fetchClasses();
          });
        }
      });
    },
  ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text("Classes", 
                style: TextStyle(color: Color(0xFF6200EE), fontSize: 22, fontWeight: FontWeight.bold)),
            
            // 1. SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF6200EE),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search Classes............",
                    hintStyle: TextStyle(color: Colors.white70),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ),

            // 2. FILTER TABS (All, Active, Completed)
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: const Color(0xFF9155FD),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: [
        _buildTab("All"),
        _buildTab("Active"),
        _buildTab("Completed"),
      ],
    ),
  ),
),

            const SizedBox(height: 15),

            // 3. CLASSES LIST (Xogta MongoDB)
            Expanded(
              child: FutureBuilder<List<ClassModel>>(
                future: futureClasses,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }
                  
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      return _buildClassCard(snapshot.data![index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

// 3. Function-ka _buildTab oo hadda ah mid la riixi karo (Interactive)
Widget _buildTab(String title) {
  // Halkaan ka eeg: isticmaal activeClassTab halkii aad ka isticmaali lahayd activeStudentTab
  bool isActive = activeClassTab == title; 
  return Expanded(
    child: GestureDetector(
      onTap: () {
        setState(() {
          activeClassTab = title; // Halkan isna ka sax
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? const Color(0xFF6200EE) : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  );
}

  // Card Builder (Kii aan hore u dhisnay ee Figma ahaa)
  Widget _buildClassCard(ClassModel classData) {
  return Container(
    margin: const EdgeInsets.only(bottom: 20),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      border: Border.all(color: Colors.orange.shade300, width: 1.2),
      boxShadow: [
        BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
      ],
    ),
    child: Stack( // Stack-ga halkan ayuu bilaabanayaa
      children: [
        Column( // Xogta fasalka
          children: [
            Row(
              children: [
                const Icon(Icons.co_present_rounded, color: Color(0xFF6200EE), size: 45),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(classData.className, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text("${classData.numberOfStudents} Students", style: const TextStyle(color: Colors.grey)),
                      Text("Subjects: ${classData.subjects.join(', ')}", 
                        maxLines: 1, overflow: TextOverflow.ellipsis, // Si uusan design-ka u xumaan
                        style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6200EE)),
               onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => AttendanceScreen(
        classId: classData.id, 
        className: classData.className
      ),
    ),
  );
},
                child: const Text("Check Attendance", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
        // Batoonka Edit oo geeska midig saaran
        Positioned(
          right: 0,
          top: 0,
          child: IconButton(
            icon: const Icon(Icons.edit, color: Colors.orange, size: 20),
            onPressed: () => _navigateToEdit(classData),
          ),
        ),
      ],
    ),
  );
}
  //
  // lib/screens/admin/classes_screen.dart

void _navigateToEdit(ClassModel classData) {
  Navigator.push(
    context,
    MaterialPageRoute(
      // Hubi in 'existingClass:' ay halkan ku qoran tahay
      builder: (context) => AddClassScreen(existingClass: classData),
    ),
  ).then((value) {
    if (value == true) {
      setState(() {
        futureClasses = ClassService().fetchClasses();
      });
    }
  });
}
}