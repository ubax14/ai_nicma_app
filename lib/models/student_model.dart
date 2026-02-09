// class Student {
//   final String id;
//   final String fullName;
//   final String email;
//   final String idNumber;

//   Student({
//     required this.id, 
//     required this.fullName, 
//     required this.email, 
//     required this.idNumber
//   });

//   factory Student.fromJson(Map<String, dynamic> json) {
//     return Student(
//       id: json['_id'] ?? '', // Haddii _id la waayo, sii ''
//       fullName: json['fullName'] ?? 'Magac ma leh', // Haddii fullName la waayo
//       email: json['email'] ?? 'Email ma leh',
//       idNumber: json['idNumber']?.toString() ?? 'N/A', // Haddii idNumber la waayo
//     );
//   }
// }



class Student {
  final String id;
  final String fullName;
  final String email;
  final String idNumber;
  final String attendancePercentage; // 👈 Tan kaliya ayaan ku daray

  Student({
    required this.id, 
    required this.fullName, 
    required this.email, 
    required this.idNumber,
    required this.attendancePercentage, // 👈 Iyo tan
  });

  factory Student.fromJson(Map<String, dynamic> json) {
  return Student(
    id: json['_id'] ?? '',
    fullName: json['fullName'] ?? 'Magac ma leh',
    email: json['email'] ?? 'Email ma leh',
    idNumber: json['idNumber']?.toString() ?? 'N/A',
    // ✅ SIIDAN U QOR: Waxaan ku darnay ?? '0' si looga fogaado null error-ka
   attendancePercentage: (json['attendancePercentage'] ?? json['attendance'] ?? '0').toString(),
  );
}

}