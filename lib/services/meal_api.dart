import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';

class MealApi {
  const MealApi();

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http
        .get(Uri.parse('$baseUrl/categories.php'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(utf8.decode(response.bodyBytes));

    final categories = data['categories'];

    if (categories is! List) {
      throw const FormatException('Invalid category data');
    }

    return categories
        .map((json) => Category.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
