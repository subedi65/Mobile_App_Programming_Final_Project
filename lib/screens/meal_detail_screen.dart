import 'package:material_ui/material_ui.dart';

import '../services/favorites_storage.dart';

import '../models/meals.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final MealApi api;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    this.api = const MealApi(),
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<Meal> _mealFuture;
  final FavoritesStorage _storage = const FavoritesStorage();

  bool _isFavorite = false;
  bool _favoriteBusy = true;
  bool _favoriteError = false;

  @override
  @override
  void initState() {
    super.initState();

    _mealFuture = widget.api.fetchMealDetails(widget.mealId);

    _loadFavoriteStatus();
  }

  void _retry() {
    setState(() {
      _mealFuture = widget.api.fetchMealDetails(widget.mealId);
    });
  }

  Future<void> _loadFavoriteStatus() async {
    setState(() {
      _favoriteBusy = true;
      _favoriteError = false;
    });

    try {
      final saved = await _storage.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        _isFavorite = saved;
        _favoriteBusy = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _favoriteBusy = false;
        _favoriteError = true;
      });
    }
  }

  Future<void> _toggleFavorite(Meal meal) async {
    setState(() {
      _favoriteBusy = true;
      _favoriteError = false;
    });

    try {
      final saved = await _storage.toggleFavorite(meal);

      if (!mounted) return;

      setState(() {
        _isFavorite = saved;
        _favoriteBusy = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved ? 'Added to favorites' : 'Removed from favorites',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _favoriteBusy = false;
        _favoriteError = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to update favorites.')),
      );
    }
  }

  Widget _buildRecipe(Meal meal) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Recipe photograph.
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 240,
            width: double.infinity,

            child: meal.imageUrl.isEmpty
                ? const Icon(Icons.restaurant, size: 80)
                : Image.network(
                    meal.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image_outlined, size: 80);
                    },
                  ),
          ),
        ),

        const SizedBox(height: 20),

        // Recipe name.
        Text(
          meal.name,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF24543D),
          ),
        ),

        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: _favoriteBusy
                ? null
                : _favoriteError
                ? _loadFavoriteStatus
                : () => _toggleFavorite(meal),

            icon: Icon(
              _favoriteError
                  ? Icons.refresh
                  : _isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),

            label: Text(
              _favoriteBusy
                  ? 'Updating favorites...'
                  : _favoriteError
                  ? 'Favorites unavailable. Retry'
                  : _isFavorite
                  ? 'Remove from favorites'
                  : 'Save to favorites',
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Category and country.
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (meal.category.isNotEmpty)
              Chip(
                avatar: const Icon(Icons.restaurant_menu, size: 18),
                label: Text(meal.category),
              ),

            if (meal.area.isNotEmpty)
              Chip(
                avatar: const Icon(Icons.public, size: 18),
                label: Text(meal.area),
              ),
          ],
        ),

        const SizedBox(height: 20),
        const Divider(),

        // Ingredients section.
        const Text(
          'Ingredients',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        if (meal.ingredients.isEmpty) const Text('No ingredients available.'),

        ...meal.ingredients.map(
          (ingredient) => Padding(
            padding: const EdgeInsets.only(bottom: 12),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  color: Color(0xFF24543D),
                  size: 20,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(ingredient, style: const TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),
        const Divider(),
        const SizedBox(height: 12),

        // Cooking instructions.
        const Text(
          'Cooking Instructions',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Text(
          meal.instructions.isEmpty
              ? 'No instructions available.'
              : meal.instructions,
          style: const TextStyle(fontSize: 16, height: 1.6),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: const Color(0xFF24543D),
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<Meal>(
        future: _mealFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 64),
                    const SizedBox(height: 16),

                    const Text(
                      'Unable to load recipe details. '
                      'Please try again.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: _retry,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          return _buildRecipe(snapshot.data!);
        },
      ),
    );
  }
}
