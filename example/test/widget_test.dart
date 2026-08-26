import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  testWidgets('the wave dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.waves_rounded), findsOneWidget);
    expect(find.byIcon(Icons.water_rounded), findsOneWidget);
    expect(find.byIcon(Icons.scuba_diving_rounded), findsOneWidget);
    expect(find.byIcon(Icons.water_drop_rounded), findsOneWidget);
    expect(find.byIcon(Icons.cottage_rounded), findsOneWidget);

    expect(find.text('Shore'), findsOneWidget);
    expect(find.text('Pools'), findsOneWidget);
    expect(find.text('Dive'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.scuba_diving_rounded));
    expect(picked, 2);
  });

  testWidgets('a spec tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'Sticky green blobs that close when poked',
          meta: 'Image · 3 reps',
          recall: 'Soak',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Sticky green blobs that close when poked'), findsOneWidget);
    expect(find.text('Soak'), findsOneWidget);
  });
}
