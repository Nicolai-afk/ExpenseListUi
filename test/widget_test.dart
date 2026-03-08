import 'package:flutter_test/flutter_test.dart';
import 'package:expense_list_app/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ExpenseApp());
    expect(find.text('My Expenses'), findsOneWidget);
  });
}