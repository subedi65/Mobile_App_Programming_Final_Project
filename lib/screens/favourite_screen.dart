import 'package:material_ui/material_ui.dart';

import '../models/meals.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final MealApi api;
  final bool active;

  const FavoritesScreen({
    super.key,
    this.api = const MealApi(),
    this.active = true,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = const FavoritesStorage();

  late Future<List<Meal>> _favoritesFuture;

  @override
  void initState() {
    super.initState();

    _favoritesFuture = widget.active
        ? _storage.loadFavorites()
        : Future.value(<Meal>[]);
  }

  @override
  void didUpdateWidget(covariant FavoritesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.active && !oldWidget.active) {
      _favoritesFuture = _storage.loadFavorites();
    }
  }

  void _reload() {
    setState(() {
      _favoritesFuture = _storage.loadFavorites();
    });
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MealDetailScreen(mealId: meal.id, api: widget.api),
      ),
    );

    if (!mounted) return;

    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Your saved recipes',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),

        Expanded(
          child: FutureBuilder<List<Meal>>(
            future: _favoritesFuture,

            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Unable to load favorites.'),
                      ElevatedButton(
                        onPressed: _reload,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              final meals = snapshot.data ?? [];

              if (meals.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: Color(0xFF24543D),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No favorites yet',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Tap the heart on a recipe '
                          'to save it here.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  final meal = meals[index];

                  return MealCard(meal: meal, onTap: () => _openMeal(meal));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
