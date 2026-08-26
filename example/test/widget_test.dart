import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the studio dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.brush_rounded), findsOneWidget);
    expect(find.byIcon(Icons.meeting_room_rounded), findsOneWidget);
    expect(find.byIcon(Icons.local_fire_department_rounded), findsOneWidget);
    expect(find.byIcon(Icons.opacity_rounded), findsOneWidget);
    expect(find.byIcon(Icons.kitchen_rounded), findsOneWidget);

    expect(find.text('Studio'), findsOneWidget);
    expect(find.text('Kilns'), findsOneWidget);
    expect(find.text('Fire'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.local_fire_department_rounded));
    expect(picked, 2);
  });

  testWidgets('a ware tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'A wall that goes straight up from the wheel',
          meta: 'Image · 3 reps',
          recall: 'Bone',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('A wall that goes straight up from the wheel'), findsOneWidget);
    expect(find.text('Bone'), findsOneWidget);
  });
}
