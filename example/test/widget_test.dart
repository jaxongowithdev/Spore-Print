import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  testWidgets('the film strip shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.camera_roll_rounded), findsOneWidget);
    expect(find.byIcon(Icons.view_agenda_rounded), findsOneWidget);
    expect(find.byIcon(Icons.shutter_speed_rounded), findsOneWidget);
    expect(find.byIcon(Icons.contrast_rounded), findsOneWidget);
    expect(find.byIcon(Icons.checkroom_rounded), findsOneWidget);

    expect(find.text('Lab'), findsOneWidget);
    expect(find.text('Trays'), findsOneWidget);
    expect(find.text('Expose'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.shutter_speed_rounded));
    expect(picked, 2);
  });

  testWidgets('a frame tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'A box that clicks then waits',
          meta: 'Image · 3 reps',
          recall: 'Dip',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('A box that clicks then waits'), findsOneWidget);
    expect(find.text('Dip'), findsOneWidget);
  });
}
