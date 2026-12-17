import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr03_hello_flutter/app.dart';

void main() {
  testWidgets('Вітання змінюється після натискання кнопки', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HelloApp());

    expect(find.text('Hello, World!'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('Привіт, світе!'), findsOneWidget);
  });
}
