import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<Meal> favorites;
  final Function(Meal) onFavoriteChanged;

  const SearchScreen({
    super.key,
    required this.favorites,
    required this.onFavoriteChanged,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi api = MealApi();
  final TextEditingController controller = TextEditingController();
  List<Meal> results = [];
  bool isLoading = false;
  bool hasSearched = false;
  String errorMessage = '';

  Future<void> search() async {
    final query = controller.text.trim();
    if (query.isEmpty) return;

    setState(() {
      isLoading = true;
      hasSearched = true;
      errorMessage = '';
    });

    try {
      final result = await api.searchMeals(query);
      if (!mounted) return;
      setState(() {
        results = result;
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
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: 'Search meal name',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: search,
              ),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => search(),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage.isNotEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(errorMessage),
                            ElevatedButton(onPressed: search, child: const Text('Retry')),
                          ],
                        ),
                      )
                    : results.isEmpty
                        ? Center(
                            child: Text(
                              hasSearched ? 'No meals found.' : 'Search for a recipe.',
                            ),
                          )
                        : ListView.builder(
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final item = results[index];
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
          ),
        ],
      ),
    );
  }
}