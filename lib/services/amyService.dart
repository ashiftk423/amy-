import 'dart:convert';
import 'package:http/http.dart' as http;

class AmyService {
  static const String baseUrl = 'https://localhost:7240'; // Your .NET API

  static Future<String> generateResponse(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/Chat/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'message': prompt}), // Match ChatRequest model
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['response'] ?? "No response from server.";
      } else {
        return "Server error: ${response.statusCode}";
      }
    } catch (e) {
      return "Error occurred: $e";
    }
  }
}
