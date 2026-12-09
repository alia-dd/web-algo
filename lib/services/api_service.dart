import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://algorithm-visualizer-backend-ej3i.onrender.com"; // replace with your hosted backend link

  // Example: Fetch all sorting algorithms
  static Future<List<dynamic>> getSortingAlgorithms() async {
    final response = await http.get(Uri.parse("$baseUrl/"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch data: ${response.statusCode}");
    }
  }

  static Future<List<String>> getSortingAlgorithmNames() async {
    final response = await http.get(Uri.parse("$baseUrl/"));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map<String>((algo) => algo["name"].toString()).toList();
    } else {
      throw Exception("Failed to fetch names: ${response.statusCode}");
    }
  }
}
