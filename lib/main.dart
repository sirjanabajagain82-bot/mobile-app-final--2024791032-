import 'package:flutter/material.dart';
import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/favorites_storage.dart';

void main() {
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Explorer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  List<Meal> favorites = [];
  final FavoritesStorage storage = FavoritesStorage();

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final saved = await storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      favorites = saved;
    });
  }

  Future<void> changeFavorite(Meal meal) async {
    final exists = favorites.any((item) => item.idMeal == meal.idMeal);

    setState(() {
      if (exists) {
        favorites.removeWhere((item) => item.idMeal == meal.idMeal);
      } else {
        favorites.add(meal);
      }
    });

    await storage.saveFavorites(favorites);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        favorites: favorites,
        onFavoriteChanged: changeFavorite,
      ),
      SearchScreen(
        favorites: favorites,
        onFavoriteChanged: changeFavorite,
      ),
      FavoritesScreen(
        favorites: favorites,
        onFavoriteChanged: changeFavorite,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Explorer')),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}