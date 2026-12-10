
import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(_titles[_selectedIndex]),
  backgroundColor: const Color(0xFF24543D),
  foregroundColor: Colors.white,

  actions: [
    IconButton(
      tooltip: 'About MealMate',
      icon: const Icon(Icons.info_outline),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AboutScreen(),
          ),
        );
      },
    ),
  ],
),

      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ClipOval(
              child: Image.asset(
                'assets/profile.jpg',
                width: 130,
                height: 130,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const CircleAvatar(
                    radius: 65,
                    child: Icon(Icons.person, size: 65),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Subedi Prabesh',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Global IT Engineering',
            textAlign: TextAlign.center,
          ),

          const Text(
            'Kyungsung University',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 24),
          const Divider(),

          const ListTile(
            leading: Icon(Icons.badge),
            title: Text('Student ID'),
            subtitle: Text('2024891216'),
          ),

          const ListTile(
            leading: Icon(Icons.school),
            title: Text('Course'),
            subtitle: Text('Mobile App Programming'),
          ),

          const ListTile(
            leading: Icon(Icons.calendar_today),
            title: Text('Semester'),
            subtitle: Text('2026-2'),
          ),

          const Divider(),
          const SizedBox(height: 16),

          const Text(
            'MealMate – Recipe Explorer',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'MealMate is a Flutter application for '
            'discovering recipes from around the world, '
            'searching for meals and saving favorites.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),

          const Text('Version 1.0.0'),
          const Text('Recipe data provided by TheMealDB.'),
        ],
      ),
    );
  }
}
