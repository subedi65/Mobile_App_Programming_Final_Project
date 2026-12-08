
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MealMate'),
        backgroundColor: const Color(0xFF24543D),
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          const Text(
            'What shall we cook?',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF24543D),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover delicious recipes from around the world.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFE2EBDD),
              borderRadius: BorderRadius.circular(20),
            ),

            child: const Row(
              children: [
                Icon(
                  Icons.restaurant_menu,
                  size: 48,
                  color: Color(0xFF24543D),
                ),

                SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Find your next meal',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text('Explore something delicious today.'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Row(
            children: [
              Expanded(
                child: CategoryCard(
                  name: 'Chicken',
                  icon: Icons.restaurant,
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: CategoryCard(
                  name: 'Seafood',
                  icon: Icons.set_meal,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Row(
            children: [
              Expanded(
                child: CategoryCard(
                  name: 'Vegetarian',
                  icon: Icons.eco,
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: CategoryCard(
                  name: 'Dessert',
                  icon: Icons.cake,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String name;
  final IconData icon;

  const CategoryCard({
    super.key,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            Icon(
              icon,
              size: 42,
              color: const Color(0xFF24543D),
            ),

            const SizedBox(height: 12),

            Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
