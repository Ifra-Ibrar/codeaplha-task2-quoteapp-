import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quote_app/main.dart';

void main() {
  testWidgets('App loads test', (WidgetTester tester) async {
    await tester.pumpWidget(const NeonQuotesApp());

    // Check UI loads
    expect(find.text('Neon Quotes'), findsOneWidget);
  });
}
