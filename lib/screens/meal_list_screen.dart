import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final String category;
  final List<Meal> favorites;
  final Function(Meal) onFavoriteChanged;

  const MealListScreen({
    super.key,
    required this.category,
    required this.favorites,
    required this.onFavoriteChanged,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi api = MealApi();
  List<Meal> meals = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await api.fetchMealsByCategory(widget.category);
      if (!mounted) return;
      setState(() {
        meals = result;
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
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(errorMessage),
                      ElevatedButton(onPressed: loadMeals, child: const Text('Retry')),
                    ],
                  ),
                )
              : meals.isEmpty
                  ? const Center(child: Text('No meals found.'))
                  : ListView.builder(
                      itemCount: meals.length,
                      itemBuilder: (context, index) {
                        final item = meals[index];
                        return MealCard(
                          meal: item,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MealDetailScreen(
                                  mealId: item.idMeal,
                                  favorites: widget.favorites,
                                  onFavoriteChanged: widget.onFavoriteChanged,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
    );
  }
}