import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:layout/main.dart';

void main() {
  testWidgets('MyPage layout and navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the initial page displays the user's name and major.
    expect(find.text('Nattapon Boonnara'), findsOneWidget);
    expect(find.text('Computer Science'), findsOneWidget);
    expect(find.text('Sisaket Page'), findsNothing);

    // Tap the 'Sisaket' icon in the BottomNavigationBar and trigger a frame.
    await tester.tap(find.byIcon(Icons.school));
    await tester.pumpAndSettle();

    // Verify that the Sisaket page content is shown.
    expect(find.text('Nattapon Boonnara'), findsNothing);
    expect(find.text('Sisaket Page'), findsOneWidget);

    // Tap the 'About' icon in the BottomNavigationBar and trigger a frame.
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    // Verify that the About page content is shown.
    expect(find.text('About Page'), findsOneWidget);
    expect(find.text('Sisaket Page'), findsNothing);
  });
}
