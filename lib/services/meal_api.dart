import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (data['categories'] as List<dynamic>? ?? []);
    return list.map((item) => Category.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse('$baseUrl/filter.php').replace(queryParameters: {'c': category});
    final response = await http.get(uri);
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (data['meals'] as List<dynamic>? ?? []);
    return list.map((item) => Meal.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<Meal?> fetchMealDetails(String id) async {
    final uri = Uri.parse('$baseUrl/lookup.php').replace(queryParameters: {'i': id});
    final response = await http.get(uri);
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) return null;
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.parse('$baseUrl/search.php').replace(queryParameters: {'s': query});
    final response = await http.get(uri);
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((item) => Meal.fromJson(item as Map<String, dynamic>)).toList();
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode != 200) {
      throw Exception('The server could not load the recipes. Please try again.');
    }
  }
}
