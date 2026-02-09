import 'package:flutter/material.dart';
import '../../services/class_service.dart'; 
import '../../services/attendance_service.dart';

class AttendanceScreen extends StatefulWidget {
  final String classId;
  final String className;

  const AttendanceScreen({super.key, required this.classId, required this.className});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final ClassService _classService = ClassService();
  final AttendanceService _attendanceService = AttendanceService();
  
  List<dynamic> students = [];
  Map<String, bool> attendanceStatus = {}; 
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  void _fetchStudents() async {
    try {
      final fetchedStudents = await _classService.getStudentsByClass(widget.classId);
      setState(() {
        students = fetchedStudents;
        for (var student in students) {
          attendanceStatus[student['_id']] = true; // Marka hore dhamaantood waa Present
        }
        isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
      }
      print("Error fetching students: $e");
    }
  }

  void _saveAttendance() async {
    // 1. Hubi in arday jirto
    if (students.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fasalkan arday kuma qorna!")),
      );
      return;
    }

    // 2. Diyaari liiska xogta dhabta ah
    List<Map<String, dynamic>> list = attendanceStatus.entries.map((entry) {
      return {
        'studentId': entry.key,
        'status': entry.value ? "Present" : "Absent"
      };
    }).toList();

    // 3. AQOONSIGA ADMIN-KA: Halkan geli ID-ga Admin-ka
    // Si kumeel gaar ah ayaan u gelinaynaa ID-gaan si error-ka u baxo
    String currentAdminId = "69820eec23c6c4595b3218d4"; 

    // 4. DIR XOGTA: Hadda waxaan bixinaynaa 4-ta argument
    bool success = await _attendanceService.saveAttendance(
      classId: widget.classId,
      attendanceList: list, 
      date: DateTime.now().toIso8601String().split('T')[0],
      userId: currentAdminId, // 👈 Tan ayaa dhimanayd oo error-ka bixinaysay!
    );

    if (success) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Xaadiriskii waa la kaydiyay!"), backgroundColor: Colors.green),
        );
        Navigator.pop(context); // Ku laabo boggii hore
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Khalad ayaa dhacay!"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.className} Attendance"),
        backgroundColor: const Color(0xFF6200EE),
        foregroundColor: Colors.white,
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator())
        : Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text("Calaamadi ardayda joogta (Present)", 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF6200EE).withOpacity(0.1),
                        child: Text(student['fullName']?[0] ?? "?"),
                      ),
                      title: Text(student['fullName'] ?? "No Name"),
                      trailing: Checkbox(
                        activeColor: const Color(0xFF6200EE),
                        value: attendanceStatus[student['_id']] ?? false,
                        onChanged: (val) {
                          setState(() {
                            attendanceStatus[student['_id']] = val!;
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
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _saveAttendance,
                  child: const Text("Save Attendance", 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
    );
  }
}