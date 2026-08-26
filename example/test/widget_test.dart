import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  testWidgets('the chart rail shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.explore_rounded), findsOneWidget);
    expect(find.byIcon(Icons.grid_view_rounded), findsOneWidget);
    expect(find.byIcon(Icons.near_me_rounded), findsOneWidget);
    expect(find.byIcon(Icons.square_foot_rounded), findsOneWidget);
    expect(find.byIcon(Icons.desk_rounded), findsOneWidget);

    expect(find.text('Chart'), findsOneWidget);
    expect(find.text('Sheets'), findsOneWidget);
    expect(find.text('Plot'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.near_me_rounded));
    expect(picked, 2);
  });

  testWidgets('a pin tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'Clock tower over a horseshoe of river',
          meta: 'Image · 3 reps',
          recall: 'Bear',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Clock tower over a horseshoe of river'), findsOneWidget);
    expect(find.text('Bear'), findsOneWidget);
  });
}
