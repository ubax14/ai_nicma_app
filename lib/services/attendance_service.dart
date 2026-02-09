// import 'dart:convert';
// // Beddel xariiqda 2-aad, kuna dhufo kan:
// import 'package:http/http.dart' as http;

// class AttendanceService {
//   // Xusuusnow inaad IP-gan beddesho markaad difaaca tagto!
//   final String baseUrl = "http://localhost:4000/api/classes";

//   Future<bool> saveAttendance({
//     required String classId,
//     required String date,
//     required List<Map<String, dynamic>> attendanceList,
//   }) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$baseUrl/save-attendance'),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "classId": classId,
//           "date": date,
//           "attendanceList": attendanceList,
//         }),
//       );

//       if (response.statusCode == 200) {
//         return true;
//       } else {
//         print("Error: ${response.body}");
//         return false;
//       }
//     } catch (e) {
//       print("Exception: $e");
//       return false;
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class AttendanceService {
  // MUHIIM: Haddii aad Android Emulator isticmaalayso, localhost u beddel 10.0.2.2
  // Haddii aad iPhone isticmaalayso, isticmaal IP-ga computer-kaaga (tusaale 192.168.1.5)
  final String baseUrl = "http://localhost:4000/api/attendance";

  // 1. Save Attendance
  // Gudaha AttendanceService.dart
// Gudaha lib/services/attendance_service.dart
// lib/services/attendance_service.dart
// lib/services/attendance_service.dart
// lib/services/attendance_service.dart
// lib/services/attendance_service.dart

Future<bool> saveAttendance({
  required String classId,
  required List<Map<String, dynamic>> attendanceList,
  required String date,
  required String userId,
}) async {
  try {
    final response = await http.post(
      Uri.parse("http://10.144.213.218:4000/api/attendance/save"), // Hubi URL-kaaga!
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "classId": classId,
        "date": date,
        "attendanceList": attendanceList, // Magacani waa inuu la mid noqdaa Backend-ka
        "userId": userId,
      }),
    );

    return response.statusCode == 200 || response.statusCode == 201;
  } catch (e) {
    print("Flutter Error: $e");
    return false;
  }
}
  // 2. Get Attendance History
  Future<List<dynamic>> getAttendanceHistory(String classId) async {
    try {
      // Waxaan ku darnay 'v' (version) si uusan App-ku u xusuusan xogtii hore (Cache)
      final response = await http.get(
        Uri.parse("$baseUrl/history/$classId?v=${DateTime.now().millisecondsSinceEpoch}")
      );
      
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body)['data'];
        
        // --- XALKA DHABTA AH ---
        // Waxaan u kala horreysiinaynaa ID-ga Database-ka (Kuwii u dambeeyay ee la keydiyay ha soo hor maraan)
        data.sort((a, b) {
          if (a['_id'] != null && b['_id'] != null) {
            return b['_id'].toString().compareTo(a['_id'].toString());
          }
          return b['date'].compareTo(a['date']);
        });
        
        return data;
      }
      return [];
    } catch (e) {
      print("Error fetching history: $e");
      return [];
    }
  }
}