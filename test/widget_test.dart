import 'package:flutter_test/flutter_test.dart';
import 'package:meal_mate/main.dart';

void main() {
  testWidgets('MealMate welcome screen test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MealMate());

    expect(find.text('MealMate'), findsOneWidget);
    expect(
      find.text('Welcome to MealMate!'),
      findsOneWidget,
    );
  });
}