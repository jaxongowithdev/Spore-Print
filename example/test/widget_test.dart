import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the shop dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.carpenter_rounded), findsOneWidget);
    expect(find.byIcon(Icons.inventory_2_rounded), findsOneWidget);
    expect(find.byIcon(Icons.content_cut_rounded), findsOneWidget);
    expect(find.byIcon(Icons.stacked_bar_chart_rounded), findsOneWidget);
    expect(find.byIcon(Icons.roofing_rounded), findsOneWidget);

    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Racks'), findsOneWidget);
    expect(find.text('Plane'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.content_cut_rounded));
    expect(picked, 2);
  });

  testWidgets('a mark tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Image',
          title: 'Two tails locking like fingers',
          meta: 'Image · 3 reps',
          recall: 'Fair',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('Two tails locking like fingers'), findsOneWidget);
    expect(find.text('Fair'), findsOneWidget);
  });
}
