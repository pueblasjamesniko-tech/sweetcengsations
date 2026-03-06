import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_model.dart';

class ApiService {
  static Future<Food> fetchFood() async {
    final response = await http.get(Uri.parse("https://foodish-api.com/api/"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return Food.fromJson(data);
    } else {
      throw Exception("Failed to load food image");
    }
  }
}
