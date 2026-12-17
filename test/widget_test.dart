import 'package:flutter_test/flutter_test.dart';

import 'package:app09/main.dart';

void main() {
  testWidgets('Sign in screen shows the expected fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExpenseTrackerApp());

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
