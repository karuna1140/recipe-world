# Recipe World – Final Mobile App Project

## Student information
- Name: **Your Name**
- Student ID: **YOUR_STUDENT_ID**
- App name: **Recipe World**

> Before submission, replace the name and student ID above and in `lib/screens/home_screen.dart`. Add your own photo to the About screen if required by your instructor.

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

Write the first line of that output here before submitting:
- Flutter version used: **ADD YOUR FLUTTER VERSION**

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
