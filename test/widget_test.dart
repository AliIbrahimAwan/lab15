import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15main/main.dart';

void main() {
  testWidgets('Checking and unchecking a task updates progress', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('0 of 5 tasks complete'), findsOneWidget);
    final firstTask = find.byType(Checkbox).first;
    await tester.tap(firstTask);
    await tester.pumpAndSettle();
    expect(find.text('1 of 5 tasks complete'), findsOneWidget);
    await tester.tap(firstTask);
    await tester.pumpAndSettle();
    expect(find.text('0 of 5 tasks complete'), findsOneWidget);
  });
}
