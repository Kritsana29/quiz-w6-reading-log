import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('reading status updates after returning from details', (
    tester,
  ) async {
    await tester.pumpWidget(const ReadingLogApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Dart');
    await tester.enterText(find.byType(TextFormField).at(1), '98');
    await tester.tap(find.text('บันทึก'));
    await tester.pumpAndSettle();

    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
    await tester.tap(find.text('Dart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('อ่านจบแล้ว'));
    await tester.pumpAndSettle();

    expect(find.text('อ่านจบ 1/1 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Dart')).style?.decoration,
      TextDecoration.lineThrough,
    );
  });
}
