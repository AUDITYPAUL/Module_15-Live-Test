import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipeScreen(),
    );
  }
}

class Recipe {
  final String title;

  Recipe({required this.title});

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json["title"],
    );
  }
}

class RecipeScreen extends StatefulWidget {
  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late Future<List<Recipe>> recipeList;

  @override
  void initState() {
    super.initState();
    recipeList = loadRecipes();
  }

  // Load JSON from assets
  Future<List<Recipe>> loadRecipes() async {
    String jsonString = await rootBundle.loadString("assets/recipes.json");

    List decoded = json.decode(jsonString);

    return decoded.map((e) => Recipe.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Food Recipes")),

      body: FutureBuilder<List<Recipe>>(
        future: recipeList,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final recipes = snapshot.data!;

          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Icon(Icons.food_bank),
                title: Text(
                  recipes[index].title,
                  style: const TextStyle(fontSize: 18),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
