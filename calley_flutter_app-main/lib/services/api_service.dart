import 'dart:convert';
import 'package:http/http.dart' as http;
import 'call_model.dart';
import 'package:calley_app/screens/testlistscreen.dart';

class ApiService {
  static const String baseUrl = "https://your-api-base-url.com"; // replace with actual
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    // if auth required:
    'Authorization': 'Bearer YOUR_TOKEN',
  };

  static Future<List<CallModel>> getCalls() async {
    final url = Uri.parse('$baseUrl/calls'); // endpoint from your Postman
    final response = await http.get(url, headers: headers);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['data'];
      return data.map((e) => CallModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch calls: ${response.statusCode}');
    }
  }

// implement other endpoints: get call by id, login, etc.
}
