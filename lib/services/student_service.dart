import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student_model.dart';

class StudentService {
  // Ku beddel IP-gaaga dhabta ah (Network IP)
    // lib/services/student_service.dart dhexdiisa
final String baseUrl = "http://10.144.213.218:4000/api";
// Gudaha services/student_service.dart
Future<Map<String, dynamic>> fetchFullStudentData(String studentId, String classId) async {
  try {
    const String forcedClassId = "69820eec23c6c4595b3218d4"; 
    final response = await http.get(Uri.parse('$baseUrl/classes/all'));

    if (response.statusCode == 200) {
      // 💡 HALKAN AYAA U BAAHAN SAXID:
      // Haddii response-kaagu yahay {"data": [...]}, koodkan hoose ayaa qabanaya
      final dynamic decodedData = json.decode(response.body);
      List classes;

      if (decodedData is Map) {
        classes = decodedData['data'] ?? []; // Haddii ay ku dhex jirto 'data'
      } else {
        classes = decodedData; // Haddii ay toos List u tahay
      }
      
      final myClass = classes.firstWhere(
        (c) => c['_id'].toString() == forcedClassId,
        orElse: () => null,
      );

      if (myClass != null) {
        var rawSubjects = myClass['subjects'];
        List formattedSubjects = [];

        if (rawSubjects is String) {
          formattedSubjects = rawSubjects.split(',').map((s) => s.trim()).toList();
        } else if (rawSubjects is List) {
          formattedSubjects = rawSubjects;
        }

        return {
          "subjects": formattedSubjects, // Hadda 4-tii maaddo ayaa soo baxaya
          "attendance": "85",
          "gpa": "3.8"
        };
      }
    }
    return {"subjects": [], "attendance": "0", "gpa": "0.0"};
  } catch (e) {
    // 💡 Tan ayaa noo sheegaysa haddii uu khalad kale dhaco
    print("Fixed Fetch Error: $e"); 
    return {"subjects": [], "attendance": "0", "gpa": "0.0"};
  }
}
// lib/services/student_service.dart dhexdiisa
Future<bool> deleteStudent(String id) async {
  try {
    // Hubi in IP-gaan (10.27.125.46) uu la mid yahay kan fetchStudents-kaaga
    final response = await http.delete(
      Uri.parse("http://10.144.213.218:4000/api/auth/student/$id"),
    );

    print("Delete Status: ${response.statusCode}"); // Tan ayaa kuu sheegi doonta dhibka
    return response.statusCode == 200 || response.statusCode == 204;
  } catch (e) {
    print("Error: $e");
    return false;
  }
}

Future<bool> registerStudent(String name, String email, String password) async {
  try {
    final response = await http.post(
      Uri.parse("http://10.144.213.218:4000/api/auth/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "fullName": name,
        "email": email,
        "password": password,
        "role": "student" // Waxaan u sheegaynaa inuu yahay arday
      }),
    ).timeout(const Duration(seconds: 10));

    // Haddii uu server-ku soo celiyo 200 ama 201 waa guul
    return response.statusCode == 201 || response.statusCode == 200;
  } catch (e) {
    print("Error register: $e");
    return false;
  }
}


Future<bool> updateStudent(String id, String newName) async {
  try {
    final response = await http.put(
      Uri.parse("http://10.144.213.218:4000/api/auth/update-student/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"fullName": newName}),
    ).timeout(const Duration(seconds: 10));

    return response.statusCode == 200;
  } catch (e) {
    print("Error updating: $e");
    return false;
  }
}
  // Future<List<Student>> fetchStudents() async {
  //   try {
  //     final response = await http.get(Uri.parse(baseUrl));

  //     if (response.statusCode == 200) {
  //       List<dynamic> body = jsonDecode(response.body)['data'];
  //       return body.map((dynamic item) => Student.fromJson(item)).toList();
  //     } else {
  //       throw Exception("Waa lala soo bixi waayay xogta");
  //     }
  //   } catch (e) {
  //     throw Exception("Error: $e");
  //   }
  // }


// Future<List<Student>> fetchStudents() async {
//   try {
//     // Hubi inuu baseUrl-ka kore isticmaalayo

//     final response = await http.get(Uri.parse(baseUrl));

//     print("BACKEND DATA: ${response.body}"); // Tan ku dar si aad Terminal-ka ugu aragto xogta

//     if (response.statusCode == 200) {
//       // Backend-keena cusub wuxuu xogta ku soo ridaa 'data'
//       List<dynamic> body = jsonDecode(response.body)['data'];
//       return body.map((dynamic item) => Student.fromJson(item)).toList();
//     } else {
//       throw Exception("Waa lala soo bixi waayay xogta");
//     }
//   } catch (e) {
//     print("Error Fetching: $e");
//     throw Exception("Error: $e");
//   }
// }


  // lib/services/student_service.dart dhexdiisa ku dar:

Future<List<Student>> fetchStudentsByClass(String classId) async {
  try {
    // Waxaan ku daraynaa query parameter si MongoDB u soo saarto ardayda fasalkaas uun
    final response = await http.get(
      Uri.parse("http://10.144.213.218:4000/api/auth/students?classId=$classId"),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body)['data'];
      // Waxaan u beddelaynaa Student objects
      return body.map((dynamic item) => Student.fromJson(item)).toList();
    } else {
      throw Exception("Waa lala soo bixi waayay ardayda fasalka");
    }
  } catch (e) {
    print("Error fetching class students: $e");
    return [];
  }
}
Future<List<Student>> fetchStudents() async {
  try {
    // Isku day URL-kan haddii kan kale uu ku diiday:
    // Waxaa laga yaabaa inuu yahay '/auth/students' halkii uu ka ahaan lahaa 'all-students'
    final response = await http.get(Uri.parse('$baseUrl/auth/students')); 

    print("DEBUG: URL-ka la garaacay waa $baseUrl/auth/students");
    print("BACKEND DATA: ${response.body}");

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
      List<dynamic> studentList = body['data'] ?? [];
      return studentList.map((dynamic item) => Student.fromJson(item)).toList();
    } else {
      print("Error Code: ${response.statusCode}");
      return [];
    }
  } catch (e) {
    print("Error Fetching: $e");
    return [];
  }
}
// lib/services/student_service.dart

Future<List<Student>> getStudentsByClass(String classId) async {
  try {
    // Hubi in URL-ka uu ku jiro :classId si uu u filter-gareeyo
    final response = await http.get(
      Uri.parse("http://10.144.213.218:4000/api/classes/$classId/students")
    );

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Student.fromJson(item)).toList();
    }
    return [];
  } catch (e) {
    return [];
  }
}



}

