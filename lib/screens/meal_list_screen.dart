import 'package:material_ui/material_ui.dart';

import '../models/meals.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final String categoryName;
  final MealApi api;

  const MealListScreen({
    super.key,
    required this.categoryName,
    this.api = const MealApi(),
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  late Future<List<Meal>> _mealsFuture;

  @override
  void initState() {
    super.initState();

    _mealsFuture = widget.api.fetchMealsByCategory(widget.categoryName);
  }

  void _retry() {
    setState(() {
      _mealsFuture = widget.api.fetchMealsByCategory(widget.categoryName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: const Color(0xFF24543D),
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<Meal>>(
        future: _mealsFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 64),
                    const SizedBox(height: 16),
                    const Text(
                      'Unable to load meals. '
                      'Please check your connection.',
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

          final meals = snapshot.data ?? [];

          if (meals.isEmpty) {
            return const Center(child: Text('No meals found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: meals.length,

            itemBuilder: (context, index) {
              final meal = meals[index];

              return MealCard(
                meal: meal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MealDetailScreen(mealId: meal.id, api: widget.api),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
