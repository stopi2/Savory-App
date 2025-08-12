import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import 'recipe_service.dart';
import 'recipe_detail_screeen.dart';

class RecipeRecommendationScreen extends StatefulWidget {
  final List<String> ingredients;
  final int time;

  RecipeRecommendationScreen({required this.ingredients, required this.time});

  @override
  _RecipeRecommendationScreenState createState() =>
      _RecipeRecommendationScreenState();
}

class _RecipeRecommendationScreenState
    extends State<RecipeRecommendationScreen> {
  late Future<List<Map<String, dynamic>>> _recipeFuture;

  @override
  void initState() {
    super.initState();
    _recipeFuture = RecipeService().fetchRecipes(widget.ingredients, widget.time);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recipe Recommendations')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No recipes found.'));
          }

          final recipes = snapshot.data!;
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Two cards per row
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return FlipCard(
                front: _buildFrontCard(recipe),
                back: _buildBackCard(context, recipe),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildFrontCard(Map<String, dynamic> recipe) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            recipe['image'] ?? '',
            height: 120,
            width: 120,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image_not_supported),
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              recipe['title'] ?? '',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackCard(BuildContext context, Map<String, dynamic> recipe) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      color: Colors.teal,
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeDetailScreen(
                  title: recipe['title'] ?? '',
                  imageUrl: recipe['image'] ?? '',
                  readyInMinutes: recipe['readyInMinutes'] ?? widget.time,
                  ingredients: recipe['ingredients'] ?? widget.ingredients,
                  instructions:
                  recipe['instructions'] ?? 'Instructions not available.',
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.teal,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text('View Recipe'),
        ),
      ),
    );
  }
}
