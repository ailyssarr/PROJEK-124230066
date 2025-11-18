import 'dart:convert';
import 'package:http/http.dart' as http;

class NutritionService {
  static const String apiKey = 'EwKYgD8OL4QuyYOknq/Z3g==N3c9BdHSXZ0wzL0t';

  static Future<Map<String, dynamic>?> fetchNutrition(String query) async {
    final url = Uri.parse('https://api.calorieninjas.com/v1/nutrition?query=$query');
    final response = await http.get(url, headers: {'X-Api-Key': apiKey});

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load nutrition data');
    }
  }
}
