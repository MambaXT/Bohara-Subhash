import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. Get all meal categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List categories = data['categories'];

      return categories.map((item) => Category.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Get meals by category
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$baseUrl/filter.php?c=$category');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List? meals = data['meals'];

      if (meals == null) return [];

      return meals.map((item) => Meal.fromSummaryJson(item)).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Get full meal details
  Future<Meal> fetchMealDetails(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List? meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        throw Exception('Meal not found');
      }

      return Meal.fromJson(meals.first);
    } else {
      throw Exception('Failed to load meal details');
    }
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse('$baseUrl/search.php?s=$query');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List? meals = data['meals'];

      if (meals == null) return [];

      return meals.map((item) => Meal.fromSummaryJson(item)).toList();
    } else {
      throw Exception('Search failed');
    }
  }
}
