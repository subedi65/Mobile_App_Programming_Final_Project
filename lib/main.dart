
import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MealMate());
}

class MealMate extends StatelessWidget {
  const MealMate({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MealMate',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF24543D),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF7EF),
        useMaterial3: true,
      ),

      home: const HomeScreen(),
    );
  }
}
