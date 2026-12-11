import 'package:material_ui/material_ui.dart';

import '../services/meal_api.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'favourite_screen.dart';
import "about_screen.dart";

class MainScreen extends StatefulWidget {
  final MealApi api;
  final VoidCallback? onToggleTheme;

const MainScreen({
  super.key,
  this.api=const MealApi(),
  this.onToggleTheme,
});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<String> _titles = const ['MealMate', 'Search', 'Favorites'];

  void _changeTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(_titles[_selectedIndex]),
  backgroundColor: const Color(0xFF24543D),
  foregroundColor: Colors.white,

  actions: [
          if (widget.onToggleTheme != null)
            IconButton(
              tooltip: 'Change Theme',
              onPressed: widget.onToggleTheme,
              icon: Icon(
                Theme.of(context).brightness == Brightness.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
            ),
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
  ]

),

      body: IndexedStack(
        index: _selectedIndex,

        children: [
          HomeScreen(api: widget.api),

          SearchScreen(api: widget.api),

          FavoritesScreen(api: widget.api, active: _selectedIndex == 2),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _changeTab,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),

          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
