import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';



  static const Duration apiTimeout =
      Duration(seconds: 5);

  static Future<Map<String, dynamic>> request(
    Uri url,
  ) async {
    try {
      final response = await http
          .get(url)
          .timeout(apiTimeout);

      if (response.statusCode != 200) {
        throw Exception(
          'Server error. Please try again.',
        );
      }

      return jsonDecode(response.body)
          as Map<String, dynamic>;

    } on TimeoutException {
      throw Exception(
        'Request timed out after 5 seconds. Please try again.',
      );
    } catch (e) {
      rethrow;
    }
  }
}


  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode != 200) {
      throw Exception('Could not load categories. Please try again.');
    }

    final data = jsonDecode(response.body);
    final List list = data['categories'] ?? [];

    return list.map((item) => Category.fromJson(item)).toList();
  }
  
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$baseUrl/filter.php?c=${Uri.encodeComponent(category)}');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Could not load meals. Please try again.');
    }

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    return list.map((item) => Meal.fromJson(item)).toList();
  }

  Future<Meal> fetchMealDetails(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Could not load recipe details. Please try again.');
    }
    

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    if (list.isEmpty) {
      throw Exception('Recipe not found.');
    }

    return Meal.fromJson(list[0]);
  }

  Future<List<Meal>> searchMeals(String name) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(name)}'),
    );

    if (response.statusCode != 200) {
      throw Exception('Search failed. Please try again.');
    }

    final data = jsonDecode(response.body);
    final List list = data['meals'] ?? [];

    return list.map((item) => Meal.fromJson(item)).toList();
  }
}