import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../services/attendance_service.dart';

class AttendanceHistoryScreen extends StatefulWidget {
  final String classId;
  final String className;

  const AttendanceHistoryScreen({super.key, required this.classId, required this.className});

  @override
  State<AttendanceHistoryScreen> createState() => _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState extends State<AttendanceHistoryScreen> {
  final AttendanceService _attendanceService = AttendanceService();

  // Function lagu cusboonaysiinayo xogta
  Future<void> _refreshHistory() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text("${widget.className} History", 
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white, 
        elevation: 0, 
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black), 
          onPressed: () => Navigator.pop(context)
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshHistory,
        color: const Color(0xFF6200EE),
        child: FutureBuilder<List<dynamic>>(
          future: _attendanceService.getAttendanceHistory(widget.classId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return ListView( // ListView waxaa loo isticmaalay si RefreshIndicator u shaqeeyo
                children: const [
                  SizedBox(height: 200),
                  Center(child: Text("No history found.")),
                ],
              );
            }

            final history = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final record = history[index];
                
                // Hubi dhammaan furayaasha suurtogalka ah
                List students = record['attendanceList'] ?? record['students'] ?? record['attendance'] ?? [];
                
                return _buildFigmaHistoryItem(record, students);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildFigmaHistoryItem(dynamic record, List students) {
    int total = students.length;
    int present = students.where((s) {
      final status = s['status']?.toString().toLowerCase() ?? "";
      return status == 'present';
    }).length;

    int absent = total - present;
    double percentage = total > 0 ? (present / total) * 100 : 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20), 
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)]
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18, color: Colors.deepPurpleAccent),
                  const SizedBox(width: 10),
                  Text(record['date'] ?? "No Date", 
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Text("${percentage.toStringAsFixed(0)}%", 
                style: GoogleFonts.poppins(
                  color: percentage >= 50 ? Colors.green : Colors.orange, 
                  fontWeight: FontWeight.bold
                )),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 38,
              child: Row(
                children: [
                  if (present > 0) 
                    Expanded(
                      flex: present, 
                      child: Container(
                        color: const Color(0xFF8FFB8F), 
                        alignment: Alignment.centerLeft, 
                        padding: const EdgeInsets.only(left: 10), 
                        child: const Text("Present", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))
                      )
                    ),
                  if (absent > 0) 
                    Expanded(
                      flex: absent, 
                      child: Container(
                        color: const Color(0xFFFF5C5C),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 10),
                        child: const Text("Absent", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white))
                      )
                    ),
                  if (total == 0)
                    Expanded(child: Container(color: Colors.grey.shade200, child: const Center(child: Text("No Data"))))
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("$present Present", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
              Text("$absent Absent", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}