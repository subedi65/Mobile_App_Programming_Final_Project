import 'package:material_ui/material_ui.dart';

import '../models/meals.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final MealApi api;

  const SearchScreen({super.key, this.api = const MealApi()});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  Future<List<Meal>>? _searchFuture;
  String _lastQuery = '';

  void _search(String value) {
    final query = value.trim();

    setState(() {
      _lastQuery = query;

      _searchFuture = query.isEmpty ? null : widget.api.searchMeals(query);
    });
  }

  void _clearSearch() {
    _controller.clear();
    _search('');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildResults() {
    if (_searchFuture == null) {
      return const Center(
        child: Text(
          'Enter a meal name to start searching.',
          textAlign: TextAlign.center,
        ),
      );
    }

    return FutureBuilder<List<Meal>>(
      future: _searchFuture,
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
                    'Unable to search meals. '
                    'Please check your connection.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _search(_lastQuery),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final meals = snapshot.data ?? [];

        if (meals.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off, size: 64),
                const SizedBox(height: 16),
                Text(
                  'No meals found for "$_lastQuery".',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Find a recipe',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: _search,

                decoration: InputDecoration(
                  hintText: 'Search meals...',
                  prefixIcon: const Icon(Icons.search),

                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _clearSearch,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _search(_controller.text),
                  icon: const Icon(Icons.search),
                  label: const Text('Search recipes'),
                ),
              ),
            ],
          ),
        ),

        Expanded(child: _buildResults()),
      ],
    );
  }
}
