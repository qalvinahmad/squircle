import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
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

  Future<void> pump(WidgetTester tester, Widget child, {double textScale = 1}) {
    return tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(body: Center(child: child)),
        ),
      ),
    );
  }

  const gradient = LinearGradient(colors: [Colors.red, Colors.blue]);

  testWidgets('gradient wins when a color is also given', (tester) async {
    await pump(
      tester,
      const Column(
        children: [
          SquircleAvatar(backgroundColor: Colors.green, gradient: gradient),
          SquircleContainer(
            width: 20,
            height: 20,
            color: Colors.green,
            gradient: gradient,
          ),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    final decorations = tester
        .widgetList<Container>(find.byType(Container))
        .map((c) => c.decoration)
        .whereType<ShapeDecoration>()
        .toList();
    expect(decorations, hasLength(2));
    for (final decoration in decorations) {
      expect(decoration.gradient, gradient);
      expect(decoration.color, isNull);
    }
  });

  testWidgets('long initials stay inside the avatar', (tester) async {
    await pump(
      tester,
      const SquircleAvatar(size: 40, initials: 'abcdef'),
      textScale: 3,
    );

    final avatar = tester.getRect(find.byType(SquircleAvatar));
    final text = tester.getRect(find.text('ABCDEF'));
    expect(avatar.size, const Size(40, 40));
    expect(text.width, lessThanOrEqualTo(32.01));
    expect(text.height, lessThanOrEqualTo(40.01));
    final paragraph = tester.renderObject<RenderParagraph>(find.text('ABCDEF'));
    expect(paragraph.size.width, paragraph.getMaxIntrinsicWidth(double.infinity),
        reason: 'laid out on a single, unwrapped line');
  });

  testWidgets('child is clipped to the squircle', (tester) async {
    await pump(
      tester,
      const SquircleAvatar(size: 40, child: ColoredBox(color: Colors.red)),
    );

    expect(
      find.ancestor(
        of: find.byWidgetPredicate(
          (w) => w is ColoredBox && w.color == Colors.red,
        ),
        matching: find.descendant(
          of: find.byType(SquircleAvatar),
          matching: find.byType(ClipPath),
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('badge can be placed at the bottom right', (tester) async {
    await pump(
      tester,
      const SquircleAvatar(
        size: 40,
        showBadge: true,
        badgeAlignment: Alignment.bottomRight,
      ),
    );

    expect(
      tester.getBottomRight(find.byType(SquircleBadge)),
      tester.getBottomRight(find.byType(SquircleAvatar)),
    );
  });

  testWidgets('image is used instead of the initials', (tester) async {
    final image = MemoryImage(
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
      ),
    );
    await pump(tester, SquircleAvatar(image: image, initials: 'A'));

    expect(find.text('A'), findsNothing);
    final container = tester.widget<Container>(find.byType(Container).first);
    final decoration = container.decoration! as ShapeDecoration;
    expect(decoration.image!.image, image);
    expect(tester.takeException(), isNull);
  });
}
