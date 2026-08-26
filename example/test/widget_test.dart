import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  testWidgets('the shelf shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.bakery_dining_rounded), findsOneWidget);
    expect(find.byIcon(Icons.inventory_2_rounded), findsOneWidget);
    expect(find.byIcon(Icons.local_fire_department_rounded), findsOneWidget);
    expect(find.byIcon(Icons.equalizer_rounded), findsOneWidget);
    expect(find.byIcon(Icons.kitchen_rounded), findsOneWidget);

    expect(find.text('Bench'), findsOneWidget);
    expect(find.text('Batches'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.local_fire_department_rounded));
    expect(picked, 2);
  });

  testWidgets('a card tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Ratio',
          title: 'Typical hydration for a country loaf',
          meta: 'Ratio · 3 reps',
          recall: 'Proof',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Typical hydration for a country loaf'), findsOneWidget);
    expect(find.text('Proof'), findsOneWidget);
  });
}
