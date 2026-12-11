import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String storageKey = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final savedList = prefs.getStringList(storageKey) ?? [];

    return savedList.map((item) {
      final Map<String, dynamic> json = jsonDecode(item);
      return Meal.fromJson(json);
    }).toList();
  }

  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final savedList = meals.map((meal) {
      return jsonEncode({
        'idMeal': meal.idMeal,
        'strMeal': meal.strMeal,
        'strMealThumb': meal.strMealThumb,
        'strCategory': meal.strCategory,
        'strArea': meal.strArea,
        'strInstructions': meal.strInstructions,
      });
    }).toList();

    await prefs.setStringList(storageKey, savedList);
  }
   Future<void> removeFavorite(String idMeal) async {
    final favorites = await loadFavorites();

    favorites.removeWhere((meal) => meal.idMeal == idMeal);

    await saveFavorites(favorites);
  }
}