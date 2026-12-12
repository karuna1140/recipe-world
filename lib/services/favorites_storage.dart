import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static late SharedPreferences _preferences;
  static const String _key = 'saved_favorite_meals';

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static List<Meal> getFavorites() {
    final saved = _preferences.getStringList(_key) ?? [];
    return saved.map((item) {
      return Meal.fromStorageJson(jsonDecode(item) as Map<String, dynamic>);
    }).toList();
  }

  static bool isFavorite(String mealId) {
    return getFavorites().any((meal) => meal.id == mealId);
  }

  static Future<void> toggleFavorite(Meal meal) async {
    final favorites = getFavorites();
    if (favorites.any((item) => item.id == meal.id)) {
      favorites.removeWhere((item) => item.id == meal.id);
    } else {
      favorites.add(meal);
    }
    final encoded = favorites.map((item) => jsonEncode(item.toStorageJson())).toList();
    await _preferences.setStringList(_key, encoded);
  }
}
