// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:finance_tracker/main.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FinanceTrackerApp());

    // Verify that Finance Tracker text is present
    expect(find.text('Finance Tracker'), findsOneWidget);
    expect(find.text('Comenzar'), findsOneWidget);

    // Verify the wallet icon is present
    expect(find.byIcon(Icons.account_balance_wallet), findsOneWidget);
  });
}
