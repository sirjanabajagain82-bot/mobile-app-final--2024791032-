# Recipe Explorer

## 1. Student Information
- **Name:** Srijana Bajagain
- **Student ID:** 2024791032

## 2. App Name
Recipe Explorer

## 3. About the App
Recipe Explorer is a Flutter mobile application that helps users find and explore different recipes. Users can browse meals by category, search for recipes, view recipe details, and save their favorite recipes.

## 4. Technologies Used
- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences

## 5. Flutter and Dart Version
- **Flutter:** 3.50.1
- **Dart:** 3.14.0

## 6. Main Features
- Browse meal categories.
- View meals by category.
- Search recipes by name.
- View recipe details, ingredients, and instructions.
- Add recipes to favorites.
- Remove recipes from favorites.
- Save favorite recipes locally using Shared Preferences.
## 7. Project Structure

lib/
  main.dart

  models/
    category.dart
    meal.dart

  services/
    meal_api.dart
    favorites_storage.dart

  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart

  widgets/
    meal_card.dart

  screenshots/
    home.png
    detail.png
    favorites.png
    search.png

## 8. How to Run the App
1. Clone or download this GitHub repository.
2. Open the project folder in VS Code.
3. Open the terminal.
4. Get the required packages:

   ```bash
   flutter pub get
   ```

5. Run the application:

   ```bash
   flutter run
   ```


## 9. Screenshots

### Home Screen
![Home Screen](lib/screenshots/home.png)

### Recipe Detail Screen
![Recipe Detail Screen](lib/screenshots/detail.png)

### Favorites Screen
![Favorites Screen](lib/screenshots/favorites.png)

### Search Screen
![Search Screen](lib/screenshots/search.png)