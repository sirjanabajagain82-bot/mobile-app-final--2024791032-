
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> favorites;
  final Function(Meal) onFavoriteChanged;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onFavoriteChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) {
      return const Center(
        child: Text('No favorite recipes yet.'),
      );
    }

    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final item = favorites[index];

        return Row(
          children: [
            Expanded(
              child: MealCard(
                meal: item,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(
                        mealId: item.idMeal,
                        favorites: favorites,
                        onFavoriteChanged: onFavoriteChanged,
                      ),
                    ),
                  );
                },
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: () {
                onFavoriteChanged(item);
              },
            ),
          ],
        );
      },
    );
  }
}
