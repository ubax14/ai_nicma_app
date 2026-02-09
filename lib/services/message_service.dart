import 'dart:convert';
import 'package:http/http.dart' as http;

class MessageService {
  final String url = "http://10.144.213.218:4000/api/messages/my-messages";

  Future<List<dynamic>> fetchMessages(String token) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['data'];
    }
    return [];
  }
}