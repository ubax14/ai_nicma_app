import 'package:flutter/material.dart';
import '../../services/student_service.dart'; 
import '../../services/attendance_service.dart'; 
import '../../models/student_model.dart';

class TeacherAttendanceScreen extends StatefulWidget {
  final String className;
  final String classId; 

  const TeacherAttendanceScreen({
    super.key, 
    required this.className, 
    required this.classId,
  });

  @override
  State<TeacherAttendanceScreen> createState() => _TeacherAttendanceScreenState();
}

class _TeacherAttendanceScreenState extends State<TeacherAttendanceScreen> {
  late Future<List<Student>> futureStudents;
  Map<String, bool> attendanceStatus = {};
  List<Student> _allStudents = []; 
  List<Student> _filteredStudents = []; // Liiska lagu dhex raadinayo
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureStudents = StudentService().getStudentsByClass(widget.classId);
  }

  // Function-ka sifeeya liiska markii magac la qoro
  void _runFilter(String enteredKeyword) {
    List<Student> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allStudents;
    } else {
      results = _allStudents
          .where((student) =>
              student.fullName.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      _filteredStudents = results;
    });
  }

  void _submitAttendance(BuildContext context) async {
    final AttendanceService attendanceService = AttendanceService();
    
    if (_allStudents.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lama helin arday la xaadiriyo!")),
      );
      return;
    }

    List<Map<String, dynamic>> finalAttendanceList = _allStudents.map((student) {
      return {
        'studentId': student.id,
        'status': (attendanceStatus[student.id] ?? false) ? 'Present' : 'Absent',
      };
    }).toList();

    String currentUserId = "69820eec23c6c4595b3218d4"; //

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      bool success = await attendanceService.saveAttendance(
        classId: widget.classId,
        attendanceList: finalAttendanceList, 
        date: DateTime.now().toString().split(' ')[0],
        userId: currentUserId, //
      );

      if (mounted) {
        Navigator.pop(context); 
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Attendance saved!"), backgroundColor: Colors.green),
          );
          Navigator.pop(context); 
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Khalad ayaa dhacay markii la kaydinayay!"), backgroundColor: Colors.red),
          );
        }
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      print("ERROR-KA SAVE-KA: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Attendance: ${widget.className}", 
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6200EE),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<Student>>(
        future: futureStudents,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF6200EE)));
          } else if (snapshot.hasError) {
            return Center(child: Text("Cilad: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Fasalkan arday looma diwaangelin."));
          }

          if (_allStudents.isEmpty) {
            _allStudents = snapshot.data!;
            _filteredStudents = _allStudents; 
            for (var student in _allStudents) {
              attendanceStatus.putIfAbsent(student.id, () => true);
            }
          }

          return Column(
            children: [
              // 🔍 SEARCH BAR-KA CUSUB EE HALKAN LAGU DARAY
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => _runFilter(value),
                  decoration: InputDecoration(
                    hintText: "Raadi arday...",
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF6200EE)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: const Color(0xFF6200EE).withOpacity(0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Student Name", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Total: ${_filteredStudents.length}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredStudents.length,
                  itemBuilder: (context, index) {
                    final student = _filteredStudents[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF6200EE).withOpacity(0.1),
                        child: Text(student.fullName.isNotEmpty ? student.fullName[0] : "?"),
                      ),
                      title: Text(student.fullName),
                      subtitle: Text("ID: ${student.idNumber}"),
                      trailing: Checkbox(
                        activeColor: const Color(0xFF6200EE),
                        value: attendanceStatus[student.id],
                        onChanged: (bool? value) {
                          setState(() {
                            attendanceStatus[student.id] = value!;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton(
                  onPressed: () => _submitAttendance(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6200EE),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Save Attendance", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}