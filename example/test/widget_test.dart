import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the yard dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.grass_rounded), findsOneWidget);
    expect(find.byIcon(Icons.grid_view_rounded), findsOneWidget);
    expect(find.byIcon(Icons.air_rounded), findsOneWidget);
    expect(find.byIcon(Icons.water_drop_rounded), findsOneWidget);
    expect(find.byIcon(Icons.cottage_rounded), findsOneWidget);

    expect(find.text('Yard'), findsOneWidget);
    expect(find.text('Hives'), findsOneWidget);
    expect(find.text('Smoke'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.air_rounded));
    expect(picked, 2);
  });

  testWidgets('a cell tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'Six-sided rooms packed edge to edge',
          meta: 'Image · 3 reps',
          recall: 'Nectar',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Six-sided rooms packed edge to edge'), findsOneWidget);
    expect(find.text('Nectar'), findsOneWidget);
  });
}
