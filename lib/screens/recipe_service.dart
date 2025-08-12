// recipe_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class RecipeService {
  static const String _baseUrl = 'https://api.spoonacular.com/recipes/complexSearch';
  static const String _apiKey = '33132ac18f064e16860a7d477a78a70e';

  Future<List<Map<String, dynamic>>> fetchRecipes(List<String> ingredients, int maxTime) async {
    final String ingredientsStr = ingredients.join(',');
    final Uri url = Uri.parse(
        '$_baseUrl?includeIngredients=$ingredientsStr&maxReadyTime=$maxTime&number=5&apiKey=$_apiKey&addRecipeInformation=true'
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data['results']);
    } else {
      throw Exception('Failed to load recipes');
    }
  }
}
