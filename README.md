
# MealMate – Recipe Explorer

A Flutter mobile application for discovering recipes,
exploring food categories, searching for meals, and
saving favorite recipes on the device.

## Developer Information

- Name: Subedi Prabesh
- Student ID: 2024891216
- University: Kyungsung University
- Major: Global IT Engineering
- Course: Mobile App Design
- Semester: 2026-2

## Core Features

- Browse meal categories in a dynamic grid
- Explore meals by category
- View complete recipes, ingredients and instructions
- Search meals by name
- Save and remove favorite recipes
- Persistent favorites using shared_preferences
- Home, Search and Favorites bottom navigation
- Loading indicators, error messages and retry buttons
- Personalized About screen

## Optional Extensions

- Light and dark mode switch

## Technologies

- Flutter
- Dart
- Material UI
- TheMealDB REST API
- HTTP
- shared_preferences
## Flutter Version

Flutter 3.50.0 • channel stable • https://github.com/flutter/flutter.git
## Installation and Running

1. Clone this repository.
2. Open the project folder in VS Code.
3. Start an Android or iOS emulator.
4. Run the following commands:

    flutter pub get
    flutter run

Internet access is required for retrieving live recipes.

## Project Architecture

- lib/models: Category and Meal data models
- lib/services: API requests and local storage
- lib/screens: Application screens and navigation
- lib/widgets: Reusable meal and category cards
- test: Automated application tests

## Screenshots

### Home and Recipe Details

<img src="screenshots/home.png" width="250">
<img src="screenshots/receipe.png" width="250">

### Search and Favorites

<img src="screenshots/search.png" width="250">
<img src="screenshots/favourites.png" width="250">

### About the Developer

<img src="screenshots/about.png" width="250">

## Testing

Run static analysis and automated tests:

    flutter analyze
    flutter test

## Data Source

Recipe data and images are provided by TheMealDB:
https://www.themealdb.com/

This application was developed as an educational
final project for Mobile App Design at
Kyungsung University.
