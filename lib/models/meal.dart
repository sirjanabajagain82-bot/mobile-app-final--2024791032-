
class Meal {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String strCategory;
  final String strArea;
  final String strInstructions;
  final List<String> ingredients;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.strCategory = '',
    this.strArea = '',
    this.strInstructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> ingredientList = [];

    for (int i = 1; i <= 20; i++) {
      String name = json['strIngredient$i']?.toString() ?? '';
      String measure = json['strMeasure$i']?.toString() ?? '';

      if (name.trim().isNotEmpty) {
        ingredientList.add('$measure $name'.trim());
      }
    }

    return Meal(
      idMeal: json['idMeal']?.toString() ?? '',
      strMeal: json['strMeal']?.toString() ?? '',
      strMealThumb: json['strMealThumb']?.toString() ?? '',
      strCategory: json['strCategory']?.toString() ?? '',
      strArea: json['strArea']?.toString() ?? '',
      strInstructions: json['strInstructions']?.toString() ?? '',
      ingredients: ingredientList,
    );
  }
}
