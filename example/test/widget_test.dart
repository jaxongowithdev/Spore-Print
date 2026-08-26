import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the shack dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.cell_tower_rounded), findsOneWidget);
    expect(find.byIcon(Icons.hub_rounded), findsOneWidget);
    expect(find.byIcon(Icons.graphic_eq_rounded), findsOneWidget);
    expect(find.byIcon(Icons.speed_rounded), findsOneWidget);
    expect(find.byIcon(Icons.speaker_rounded), findsOneWidget);

    expect(find.text('Shack'), findsOneWidget);
    expect(find.text('Nets'), findsOneWidget);
    expect(find.text('Key'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.graphic_eq_rounded));
    expect(picked, 2);
  });

  testWidgets('a call tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Sound',
          title: 'Three long tones that mean the letter O',
          meta: 'Sound · 3 reps',
          recall: 'Fade',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Three long tones that mean the letter O'), findsOneWidget);
    expect(find.text('Fade'), findsOneWidget);
  });
}
