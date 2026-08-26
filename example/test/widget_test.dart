import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  testWidgets('the granite bar shows five tabs and reports taps', (tester) async {
    var picked = -1;
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: OrbitDock(index: 0, onSelect: (i) => picked = i),
        ),
      ),
    ));

    expect(find.byIcon(Icons.terrain_rounded), findsOneWidget);
    expect(find.byIcon(Icons.layers_rounded), findsOneWidget);
    expect(find.byIcon(Icons.hardware_rounded), findsOneWidget);
    expect(find.byIcon(Icons.analytics_rounded), findsOneWidget);
    expect(find.byIcon(Icons.warehouse_rounded), findsOneWidget);

    expect(find.text('Field'), findsOneWidget);
    expect(find.text('Sites'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.hardware_rounded));
    expect(picked, 2);
  });

  testWidgets('a chip tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'Coarse crystals, salt-and-pepper look',
          meta: 'Image · 3 reps',
          recall: 'Split',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Coarse crystals, salt-and-pepper look'), findsOneWidget);
    expect(find.text('Split'), findsOneWidget);
  });
}
