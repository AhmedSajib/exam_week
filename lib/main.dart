import 'package:exam_week/modiul_14_exam_week_3/json_file.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Recipe> recipes = parseRecipes(recipeJson);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Recipes',
      home: Scaffold(
        appBar: AppBar(title: Text('Food Recipes')),
        body: RecipeListView(recipes: recipes),
      ),
    );
  }
}

class Recipe {
  final String title;
  final String description;
  final List<String> ingredients;

  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'],
      description: json['description'],
      ingredients: List<String>.from(json['ingredients']),
    );
  }
}

List<Recipe> parseRecipes(String jsonString) {
  final List<dynamic> decoded = jsonDecode(jsonString);
  return decoded.map((item) => Recipe.fromJson(item)).toList();
}

class RecipeListView extends StatelessWidget {
  final List<Recipe> recipes;

  RecipeListView({required this.recipes});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return ListTile(
          leading: Icon(Icons.restaurant_menu),
          title: Text(recipe.title),
          subtitle: Text(recipe.description),
        );
      },
    );
  }
}
