import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15main/main.dart';

void main() {
  testWidgets('feature task-guide', (tester) async {
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MyApp());
    await tap(find.byTooltip('Help for Public repository'));
    expect(find.byType(AlertDialog), findsOneWidget);
    await tap(find.text('Close'));
    expect(find.text('0 of 5 tasks complete'), findsOneWidget);
  });
}
