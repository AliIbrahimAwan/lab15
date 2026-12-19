import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15main/main.dart';

void main() {
  testWidgets('feature marks', (tester) async {
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MyApp());
    await tap(find.byType(Checkbox).first);
    expect(find.text('Completed tasks cover 20 of 100 marks'), findsOneWidget);
  });
}
