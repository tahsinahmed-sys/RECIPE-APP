import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/recipe.dart';

class RecipeService {
  // Load recipes from JSON file
  Future<List<Recipe>> loadRecipes() async {
    try {
      // Load JSON file from assets
      final String jsonString = await rootBundle.loadString(
        'assets/recipes.json',
      );

      // Convert JSON string into Dart Map
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      // Extract recipes list
      final List<dynamic> recipeList = jsonData['recipes'];

      // Convert each JSON object into Recipe object
      final List<Recipe> recipes = recipeList.map((recipe) {
        return Recipe.fromJson(recipe);
      }).toList();

      // Return the recipe list
      return recipes;
    } catch (e) {
      throw Exception('Failed to load recipes: $e');
    }
  }
}
