// class ClassModel {
//   final String id;
//   final String className;
//   final int numberOfStudents;
//   final List<String> subjects;

//   ClassModel({
//     required this.id,
//     required this.className,
//     required this.numberOfStudents,
//     required this.subjects,
//   });

//   factory ClassModel.fromJson(Map<String, dynamic> json) {
//     return ClassModel(
//       id: json['_id'] ?? '',
//       className: json['className'] ?? 'Unknown Class',
//       numberOfStudents: json['numberOfStudents'] ?? 0,
//       subjects: List<String>.from(json['subjects'] ?? []),
//     );
//   }
// }

class ClassModel {
  final String id;
  final String className;
  final int numberOfStudents; // Hubi in magacaan uu u qoran yahay dashboard-kaaga
  final List<String> subjects;

  ClassModel({
    required this.id,
    required this.className,
    required this.numberOfStudents,
    required this.subjects,
  });

  // Function-kan wuxuu xogta JSON-ka u beddelayaa Model-ka Flutter
  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['_id']?.toString() ?? '', // MongoDB waxay isticmaashaa _id
      className: json['className'] ?? 'Unknown Class',
      numberOfStudents: json['numberOfStudents'] ?? 0,
      // Waxaan u beddelaynaa List<String> maadaama subjects ay liis yihiin
      subjects: List<String>.from(json['subjects'] ?? []),
    );
  }
}