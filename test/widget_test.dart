
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mate/models/category.dart';
import 'package:meal_mate/services/meal_api.dart';
import 'package:meal_mate/screens/main_screen.dart';

class FakeMealApi extends MealApi {
  @override
  Future<List<Category>> fetchCategories() async {
    return const [
      Category(
        id: '2',
        name: 'Chicken',
        imageUrl: '',
      ),
    ];
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('MealMate navigation test', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MainScreen(api: FakeMealApi()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Chicken'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('Find a recipe'), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('Your saved recipes'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.text('Chicken'), findsOneWidget);
  });
}
