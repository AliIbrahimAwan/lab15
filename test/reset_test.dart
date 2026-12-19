import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15main/main.dart';

void main() {
  testWidgets('feature reset', (tester) async {
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MyApp());
    await tap(find.byType(Checkbox).first);
    await tap(find.text('Reset'));
    expect(find.text('0 of 5 tasks complete'), findsOneWidget);
    await tap(find.text('Undo'));
    expect(find.text('1 of 5 tasks complete'), findsOneWidget);
  });
}
