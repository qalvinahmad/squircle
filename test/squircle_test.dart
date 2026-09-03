import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:squircle_avatar/squircle_avatar.dart';

void main() {
  testWidgets('SquircleAvatar renders with initials', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SquircleAvatar(
              size: 50,
              initials: 'A',
              backgroundColor: Colors.purple,
            ),
          ),
        ),
      ),
    );

    expect(find.text('A'), findsOneWidget);
    expect(find.byType(SquircleAvatar), findsOneWidget);
  });

  testWidgets('SquircleAvatar renders with status badge', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SquircleAvatar(
              size: 40,
              initials: 'A',
              showBadge: true,
              badgeColor: Colors.green,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(SquircleBadge), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('SquircleAvatar responds to tap callback', (WidgetTester tester) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SquircleAvatar(
              size: 40,
              initials: 'T',
              onTap: () {
                tapped = true;
              },
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(SquircleAvatar));
    expect(tapped, isTrue);
  });

  testWidgets('SquircleContainer renders child properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SquircleContainer(
              width: 100,
              height: 100,
              color: Colors.blue,
              child: Text('Squircle Box'),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Squircle Box'), findsOneWidget);
    expect(find.byType(SquircleContainer), findsOneWidget);
  });
}
