import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meals.dart';

class MealApi {
  const MealApi();

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Failed to load data');
    }

    final data = jsonDecode(utf8.decode(response.bodyBytes));

    if (data is! Map<String, dynamic>) {
      throw const FormatException('Invalid API response');
    }

    return data;
  }

  // Fetch all food categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _getJson(Uri.parse('$baseUrl/categories.php'));

    final categories = data['categories'];

    if (categories is! List) {
      throw const FormatException('Invalid category data');
    }

    return categories
        .map((json) => Category.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': query});

    final data = await _getJson(uri);

    return _parseMeals(data);
  }

  // Fetch meals belonging to a category.
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    final data = await _getJson(uri);

    return _parseMeals(data);
  }

  // Fetch full recipe details.
  Future<Meal> fetchMealDetails(String id) async {
    final uri = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': id});

    final data = await _getJson(uri);
    final meals = _parseMeals(data);

    if (meals.isEmpty) {
      throw Exception('Recipe not found');
    }

    return meals.first;
  }

  // Convert API meal data into Dart objects.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final meals = data['meals'];

    if (meals == null) {
      return [];
    }

    if (meals is! List) {
      throw const FormatException('Invalid meal data');
    }

    return meals
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
