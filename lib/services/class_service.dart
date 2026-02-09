import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/class_model.dart';
class ClassService {
  // IP-gaaga cusub halkan hal mar ku qor (Hubi inuu yahay 10.161.227.46)
  final String baseUrl = "http://10.144.213.218:4000/api/classes";

  // 1. Soo saar dhammaan fasallada
  Future<List<ClassModel>> fetchClasses() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/all'));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body)['data'];
        return body.map((dynamic item) => ClassModel.fromJson(item)).toList();
      } else {
        throw Exception("Fasallada waa lala soo bixi waayay");
      }
    } catch (e) {
      throw Exception("Error fetching classes: $e");
    }
  }

  // 2. Ku dar fasal cusub
  Future<bool> addClass(String className, int students, List<String> subjects) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/add"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "className": className,
          "numberOfStudents": students,
          "subjects": subjects,
        }),
      );

      return response.statusCode == 201;
    } catch (e) {
      print("Network Error: $e");
      return false;
    }
  }

  // 3. Update fasal
  Future<bool> updateClass(String id, String className, int students, List<String> subjects) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/update/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "className": className,
          "numberOfStudents": students,
          "subjects": subjects,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print("Network Error: $e");
      return false;
    }
  }

  // 4. Soo saar ardayda fasal gaar ah (Kani waa kan Yusra soo saaraya)
  Future<List<dynamic>> getStudentsByClass(String classId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$classId/students'));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("Server Error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Network Error: $e");
      return [];
    }
  }

  // lib/services/class_service.dart
Future<List<ClassModel>> getClassesBySubject(String subject) async {
  print("Raadinaya fasallada maadada: $subject");
  try {
    // Isticmaal baseUrl-ka sare si uusan qalad u dhicin
    final response = await http.get(
      Uri.parse("$baseUrl?subject=$subject"), 
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body)['data'];
      return body.map((item) => ClassModel.fromJson(item)).toList();
    } else {
      return []; // Haddii uu error dhaco, ha xiro App-ka, liis madhan soo celi
    }
  } catch (e) {
    print("Error in getClassesBySubject: $e");
    return [];
  }
}

Future<List<ClassModel>> getAllClasses({required String subject}) async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)['data'];
        return data.map((json) => ClassModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load classes");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
  // 🚀 Function-ka cusub ee Dashboard-ka Admin-ka loogu talagalay
  Future<Map<String, int>> getAdminDashboardStats() async {
    try {
      // 
     final response = await http.get(Uri.parse('$baseUrl/admin/stats'));

   print("Requesting: $baseUrl/admin/stats");
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final stats = responseData['data'];
        return {
          'students': stats['students'] ?? 0,
          'teachers': stats['teachers'] ?? 0,
          'classes': stats['classes'] ?? 0,
        };
      } else {
        print("Server-ka wuu ka jawaabay laakiin waa: ${response.statusCode}");
        return {'students': 0, 'teachers': 0, 'classes': 0};
      }
    } catch (e) {
      print("Dhibaatadu waa: $e");
      return {'students': 0, 'teachers': 0, 'classes': 0};
    }
  }
}

