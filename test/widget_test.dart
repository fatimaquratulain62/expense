import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_tracker/main.dart';

void main() {
  testWidgets('shows the budget tracker dashboard and add expense sheet', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BudgetTrackerApp());
    await tester.pumpAndSettle();

    expect(find.text('Budget Tracker'), findsOneWidget);
    expect(find.text('Monthly overview'), findsOneWidget);
    expect(find.text('Add expense'), findsWidgets);

    await tester.tap(find.text('Add expense').first);
    await tester.pumpAndSettle();

    expect(find.text('Save expense'), findsOneWidget);
  });
}
