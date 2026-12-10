import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meals.dart';

class FavoritesStorage {
  const FavoritesStorage();

  static const String _key = 'favorite_meals';

  // Load saved meals from the device.
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getStringList(_key) ?? [];

    final meals = <Meal>[];

    for (final item in saved) {
      try {
        final data = jsonDecode(item);

        if (data is Map<String, dynamic>) {
          final meal = Meal.fromJson(data);

          if (meal.id.isNotEmpty) {
            meals.add(meal);
          }
        }
      } on FormatException {
        // Ignore an invalid saved entry.
      }
    }

    return meals;
  }

  // Check whether a meal is already saved.
  Future<bool> isFavorite(String mealId) async {
    final meals = await loadFavorites();

    return meals.any((meal) => meal.id == mealId);
  }

  // Add or remove a favorite.
  Future<bool> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();

    final meals = await loadFavorites();

    final exists = meals.any((item) => item.id == meal.id);

    if (exists) {
      meals.removeWhere((item) => item.id == meal.id);
    } else {
      meals.add(meal);
    }

    final encoded = meals.map((item) {
      return jsonEncode({
        'idMeal': item.id,
        'strMeal': item.name,
        'strMealThumb': item.imageUrl,
      });
    }).toList();

    final success = await prefs.setStringList(_key, encoded);

    if (!success) {
      await prefs.reload();
      throw Exception('Unable to save favorites');
    }

    return !exists;
  }
}
