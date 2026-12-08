import 'package:material_ui/material_ui.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Color(0xFF24543D)),
          SizedBox(height: 16),
          Text(
            'Your saved recipes',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Your favorite meals will appear here.'),
        ],
      ),
    );
  }
}
