
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';

void main() {
  testWidgets('Profile page test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Ziyan(),
      ),
    );

    expect(find.text('Ziyan'), findsWidgets);
    expect(find.text('Student'), findsOneWidget);
    expect(find.text('80%'), findsNWidgets(4));
    expect(find.byIcon(Icons.menu), findsOneWidget);
  });
}
