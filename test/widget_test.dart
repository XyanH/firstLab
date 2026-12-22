
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/main.dart';

void main() {
  testWidgets('Profile page test', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));

    addTearDown(() async {
      await tester.binding.setSurfaceSize(null);
    });
    
    await tester.pumpWidget(
      const MaterialApp(
        home: Hong(),
      ),
    );

    expect(find.text('Hong'), findsWidgets);
    expect(find.text('Student'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(4));
    expect(find.byIcon(Icons.menu), findsOneWidget);
  });
}
