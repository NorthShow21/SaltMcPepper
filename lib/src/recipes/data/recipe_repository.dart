import 'dart:convert';
import 'package:saltmcpepper/src/recipes/domain/recipe.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saltmcpepper/src/recipes/data/api_service.dart';

class RecipeRepository {
  final ApiService apiService;

  RecipeRepository({required this.apiService});

  Future<List<Recipe>> loadRecipes(
      {String filePath = "assets/recipes.json"}) async {
    // Load local recipes
    final response = await rootBundle.loadString(filePath);
    final localRecipes =
        (jsonDecode(response) as List).map((e) => Recipe.fromJson(e)).toList();

    // Load API recipes and transform them
    final apiRecipesData = await apiService.fetchAndTransformRecipes();
    final apiRecipes = apiRecipesData.map((e) => Recipe.fromJson(e)).toList();

    // Combine both lists
    return [...localRecipes, ...apiRecipes];
  }
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(baseUrl: 'https://www.themealdb.com/api/json/v1/1');
});

final repositoryProvider = Provider<RecipeRepository>((ref) {
  return RecipeRepository(apiService: ref.watch(apiServiceProvider));
});

final recipesProvider = FutureProvider<List<Recipe>>((ref) async {
  return ref.watch(repositoryProvider).loadRecipes();
});
