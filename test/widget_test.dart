import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:awaazekarachi/main.dart';

void main() {
  testWidgets('launches the truck art splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.textContaining('AWAAZ-E-'), findsOneWidget);
    expect(find.text('شہر کی آواز بنو'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
