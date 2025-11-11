import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:saltmcpepper/src/recipes/domain/recipe.dart';

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  Future<List<Map<String, dynamic>>> fetchAndTransformRecipes() async {
    final response =
        await http.get(Uri.parse('$baseUrl/search.php?s=Arrabiata'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body)['meals'];
      return data.map<Map<String, dynamic>>((json) {
        List<String> ingredients = [];
        for (int i = 1; i <= 20; i++) {
          String? ingredient = json['strIngredient$i'];
          if (ingredient != null && ingredient.isNotEmpty) {
            ingredients.add(ingredient);
          }
        }

        return {
          'name': json['strMeal'],
          'description': json['strCategory'],
          'imageUrl': json['strMealThumb'],
          'nutrition': {
            'calories':
                300, // Static value, because API does not provide this data
            'protein':
                15, // Static value, because API does not provide this data
            'prepTime':
                30 // Static value, because API does not provide this data
          },
          'ingredients': ingredients,
          'steps': json['strInstructions'].split('\r\n'),
          'id': json['idMeal']
        };
      }).toList();
    } else {
      throw Exception('Failed to load recipes');
    }
  }
}
