import 'package:ai_nicma_app/screens/admin/add_student_screen.dart';
import 'package:flutter/material.dart';
import '../../models/student_model.dart';
import '../../services/student_service.dart';

class StudentsScreen extends StatefulWidget {
  
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  String activeStudentTab = "All";
  late Future<List<Student>> futureStudents;
  
  @override
  void initState() {
    super.initState();
    // Marka bogga la furo, soo dacay xogta
    futureStudents = StudentService().fetchStudents();
  }
List<Student> _filterStudents(List<Student> allStudents) {
    if (activeStudentTab == "Active") {
      return allStudents.where((s) => s.fullName.isNotEmpty).toList(); 
    } else if (activeStudentTab == "Completed") {
      return []; // Hadda waa madan yahay maadaama aadan status weli ku darin
    }
    return allStudents; 
  }

  // Function-kan wuxuu dib u load-gareynayaa xogta markii wax la beddelo
  void _refreshStudents() {
    setState(() {
      futureStudents = StudentService().fetchStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.undo, color: Color(0xFF6200EE)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Students", 
          style: TextStyle(color: Color(0xFF6200EE), fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF6200EE),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search Students............",
                  hintStyle: TextStyle(color: Colors.white70),
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),

          // Tabs (All, Active, Completed)
          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  child: Container(
    decoration: BoxDecoration(
      color: const Color(0xFF6200EE).withOpacity(0.8),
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
          // Students List
          Expanded(
            child: FutureBuilder<List<Student>>(
              future: futureStudents,
              builder: (context, snapshot) {
  if (snapshot.connectionState == ConnectionState.waiting) {
    return const Center(child: CircularProgressIndicator());
  }
  
    // HALKAN AYAA LAGU YEERAYAA:
  final filteredList = _filterStudents(snapshot.data ?? []);

  return ListView.builder(
    padding: const EdgeInsets.all(20),
    itemCount: filteredList.length, // Isticmaal filteredList
    itemBuilder: (context, index) {
      final student = filteredList[index]; // Isticmaal filteredList
      return _buildStudentCard(student);
    },
  );

              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
  backgroundColor: const Color(0xFF6200EE),
  child: const Icon(Icons.add, color: Colors.white, size: 30),
  onPressed: () async {
    // 1. Sug inta laga soo laabanayo bogga Add Student
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddStudentScreen()),
    );

    // 2. Haddii result uu yahay 'true' (macnaheedu arday waa la xareeyay)
    if (result == true) {
      _refreshStudents(); // Tan ayaa dib u soo load-gareynaysa liiska
    }}
),
    );
  }

  Widget _buildTab(String label) {
  bool isActive = activeStudentTab == label;
  return Expanded(
    child: GestureDetector(
      onTap: () {
        setState(() {
          activeStudentTab = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isActive ? const Color(0xFF6200EE) : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}

  Widget _buildStudentCard(Student student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.orange.shade200, width: 1.5),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.people_alt, color: Color(0xFF6200EE), size: 35),
            title: Text(student.fullName, 
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            // HALKAN AYAA LA SAXAY: Waxaan ku darnay Row ay ku jiraan labada batoon
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Batoonka Edit
                IconButton(
                  icon: const Icon(Icons.edit, color: Color(0xFF6200EE)),
                  onPressed: () => _showEditDialog(student),
                ),
                // Batoonka Delete (Cusub)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _showDeleteDialog(student.id),
                ),
              ],
            ),
          ),
          Divider(height: 1),
           Padding(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Attendance: ${student.attendancePercentage}%", 
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
                CircleAvatar(radius: 8, backgroundColor: Colors.greenAccent),
              ],
            ),
          )
        ],
      ),
    );
  }
  void _showEditDialog(Student student) {
    TextEditingController nameController = TextEditingController(text: student.fullName);

    showDialog(
      context: context,
      barrierDismissible: false, // Inaan qasab lagu riixo batoomada
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Edit Student Name"),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: "Full Name",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6200EE),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () async {
              // 1. Dir update-ka
              bool success = await StudentService().updateStudent(student.id, nameController.text);
              
              if (success) {
                // 2. Haddii uu guulaysto, update-garee UI-ga
                _refreshStudents();
                Navigator.pop(context); // Xir dialog-ka
              } else {
                // Haddii uu diido
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Update-ku ma guulaysan!")),
                );
              }
            },
            child: const Text("Save", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
  
  void _showDeleteDialog(String id) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Ma hubtaa?"),
      content: const Text("Ardaygan xogtiisa si rasmi ah ayaa loo tirtirayaa."),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Maya"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () async {
            bool success = await StudentService().deleteStudent(id);
            if (success) {
              _refreshStudents(); // Dib u load-garee liiska
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ardayga waa la tirtiray")),
              );
            }
          },
          child: const Text("Haa, Tirtir", style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}
}