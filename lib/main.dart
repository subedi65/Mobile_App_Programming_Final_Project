
import 'package:material_ui/material_ui.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MealMate());
}

class MealMate extends StatefulWidget {
  const MealMate({super.key});

  @override
  State<MealMate> createState() => _MealMateState();
}

class _MealMateState extends State<MealMate> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MealMate',
      debugShowCheckedModeBanner: false,

      themeMode: _isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF24543D),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF7EF),
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF24543D),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      home: MainScreen(
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
