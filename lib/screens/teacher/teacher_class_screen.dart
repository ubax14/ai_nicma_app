import 'package:flutter/material.dart';
import '../../services/class_service.dart';
import '../../models/class_model.dart';
import 'teacher_attendance_screen.dart';

class TeacherClassesScreen extends StatefulWidget {
  final Map<String, dynamic> userData;
  const TeacherClassesScreen({super.key, required this.userData});

  @override
  State<TeacherClassesScreen> createState() => _TeacherClassesScreenState();
}

class _TeacherClassesScreenState extends State<TeacherClassesScreen> {
  String _activeTab = "All";
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Sidii Dashboard-ka, halkan ka soo saar maadada
    String teacherSubject = widget.userData['subject'] ?? "Math";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0, backgroundColor: Colors.white,
        title: const Text("My Classes", style: TextStyle(color: Color(0xFF6200EE), fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search class name...",
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true, fillColor: const Color(0xFF6200EE),
                hintStyle: const TextStyle(color: Colors.white70),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          // 🏷️ Tabs (All, Active, Completed)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ["All", "Active", "Completed"].map((tab) => _buildTab(tab)).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // 📚 FutureBuilder sidii Dashboard-ka aad u isticmaashay
          Expanded(
            child: FutureBuilder<List<ClassModel>>(
              future: ClassService().getClassesBySubject(teacherSubject), // 👈 Sidii aad rabtay
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF6200EE)));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("No classes found for $teacherSubject"));
                }

                // Sifeynta Search-ka iyo Tabs-ka
                final classes = snapshot.data!.where((cls) {
                  final nameMatch = cls.className.toLowerCase().contains(_searchQuery.toLowerCase());
                  return nameMatch; // Halkan logic-ga Tabs-ka ayaad ku dari kartaa hadhow
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: classes.length,
                  itemBuilder: (context, index) {
                    final cls = classes[index];
                    return _buildClassCard(cls, teacherSubject);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- UI HELPER METHODS ---

  Widget _buildTab(String label) {
    bool isActive = _activeTab == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = label),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF6200EE) : Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label, textAlign: TextAlign.center, 
            style: TextStyle(color: isActive ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
      ),
    );
  }

  Widget _buildClassCard(ClassModel cls, String subject) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.school_rounded, size: 40, color: Color(0xFF6200EE)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cls.className, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text("$subject • ${cls.numberOfStudents} Students", style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => TeacherAttendanceScreen(className: cls.className, classId: cls.id)
              ));
            },
            icon: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF6200EE), size: 20),
          )
        ],
      ),
    );
  }
}