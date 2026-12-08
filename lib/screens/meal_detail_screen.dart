import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final List<Meal> favorites;
  final Function(Meal) onFavoriteChanged;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.favorites,
    required this.onFavoriteChanged,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi api = MealApi();
  Meal? meal;
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadDetails();
  }

  Future<void> loadDetails() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await api.fetchMealDetails(widget.mealId);
      if (!mounted) return;
      setState(() {
        meal = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recipe Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage.isNotEmpty || meal == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recipe Details')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(errorMessage.isEmpty ? 'Recipe not found.' : errorMessage),
              ElevatedButton(onPressed: loadDetails, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    final currentMeal = meal!;
    final isFavorite = widget.favorites.any(
      (item) => item.idMeal == currentMeal.idMeal,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(currentMeal.strMeal),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
            onPressed: () => widget.onFavoriteChanged(currentMeal),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            currentMeal.strMealThumb,
            height: 220,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                height: 180,
                child: Icon(Icons.restaurant, size: 70),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            currentMeal.strMeal,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text('Category: ${currentMeal.strCategory}'),
          Text('Area: ${currentMeal.strArea}'),
          const SizedBox(height: 18),
          const Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ...currentMeal.ingredients.map((item) => Text('• $item')),
          const SizedBox(height: 18),
          const Text('Instructions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(currentMeal.strInstructions),
        ],
      ),
    );
  }
}