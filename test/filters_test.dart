import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15main/main.dart';

void main() {
  testWidgets('feature filters', (tester) async {
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MyApp());
    await tap(find.text('Completed'));
    expect(find.text('No completed tasks yet.'), findsOneWidget);
    await tap(find.text('Pending'));
    await tap(find.byType(Checkbox).first);
    expect(find.textContaining('Public repository'), findsNothing);
    await tap(find.text('Completed'));
    expect(find.textContaining('Public repository'), findsOneWidget);
  });
}
