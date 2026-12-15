import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String favoritesKey = 'favorite_meals';

  // Load saved favorite meals
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = prefs.getStringList(favoritesKey) ?? [];

    return savedMeals.map((item) {
      final json = jsonDecode(item);

      return Meal.fromSummaryJson(json);
    }).toList();
  }

  // Save favorite meals
  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = meals.map((meal) {
      return jsonEncode({
        'idMeal': meal.id,
        'strMeal': meal.name,
        'strMealThumb': meal.thumbnail,
      });
    }).toList();

    await prefs.setStringList(favoritesKey, savedMeals);
  }
}
