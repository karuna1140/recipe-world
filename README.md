# Recipe World – Final Mobile App Project

## Student information
- Name: Gurung Karuna
- Student ID: 2024791140
- App name: Recipe World


## Description
Recipe World is a Flutter recipe browsing app powered by TheMealDB API. Users can browse categories, view meals, search by name, read recipe details, and save favorites on their device.

## Features
- Browse meal categories in a grid.
- Browse meals in a selected category.
- View recipe image, category, area, ingredients, measures, and instructions.
- Search meals by name with a no-results message.
- Save and remove favorites using `shared_preferences`.
- Bottom navigation: Home, Search, Favorites.
- Loading indicators, error messages, and Retry actions.
- About information dialog.

## Technologies
- Flutter and Dart
- `http` for API requests
- `shared_preferences` for local favorites
- TheMealDB API: https://www.themealdb.com/api/json/v1/1

## Requirements
Install Flutter and Android Studio (or another supported emulator). Check your Flutter version with:

```bash
flutter --version
```

- Flutter version used: 3.50.0
- Dart version: 3.14.0

## Run the app
1. Clone the GitHub repository.
2. Open a terminal in the project folder.
3. Run:

```bash
flutter pub get
flutter run
```

The project uses the public TheMealDB test key `1`; no API account is required.

## Screenshots
Add at least three screenshots from your running app before submission:
1. `screenshots/home.png` – Home categories.
2. `screenshots/meal_detail.png` – Meal detail.
3. `screenshots/favorites.png` – Favorites screen.

Create a `screenshots` folder and place your actual emulator screenshots inside it.

## Optional extensions
- None implemented in this version.

## GitHub submission checklist
- [ ] Replace student name and student ID.
- [ ] Add your photo to the About screen if required.
- [ ] Add at least three real app screenshots.
- [ ] Add Flutter version.
- [ ] Test with `flutter pub get` and `flutter run`.
- [ ] Make at least 10 meaningful commits over the project period.
- [ ] Confirm `build/` and `.dart_tool/` are not committed.
- [ ] Submit the GitHub repository URL before December 12, 2026.


## Application Architecture

The Recipe World application follows a simple folder-based structure.

- models: Contains Category and Meal data models.
- services: Handles API requests and local favorite storage.
- screens: Contains Home, Search, Favorites, Meal List, and Meal Details screens.
- widgets: Contains reusable meal card components.

## API Integration

The application uses TheMealDB API to retrieve recipe information.

The API service provides functions to:
- Fetch meal categories.
- Fetch meals by category.
- Retrieve detailed meal information.
- Search meals by name.

## Local Data Storage

The application uses SharedPreferences to store favorite recipes locally. Saved favorites remain available after restarting the application.

## API Endpoints

Recipe World uses the following TheMealDB API endpoints:

| Endpoint | Purpose |
|---|---|
| `categories.php` | Retrieves meal categories |
| `filter.php?c=Category` | Retrieves meals by category |
| `lookup.php?i=MealID` | Retrieves detailed meal information |
| `search.php?s=MealName` | Searches meals by name |

All API requests are managed through the `MealApi` service class.

## Favorites
Users can add and remove favorite recipes using the heart icon. Favorites are saved on the device using SharedPreferences, so they remain after restarting the app.

## Navigation
The app has three main sections: Home, Search, and Favorites. Users can switch between them using the bottom navigation bar.

## Error Handling
The app displays loading indicators while fetching data. If an error occurs, it shows an error message and a Retry button.

## Developer
Developed by Gurung Karuna as a Flutter final mobile application project.