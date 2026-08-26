import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the stone dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.layers_rounded), findsOneWidget);
    expect(find.byIcon(Icons.view_agenda_rounded), findsOneWidget);
    expect(find.byIcon(Icons.print_rounded), findsOneWidget);
    expect(find.byIcon(Icons.equalizer_rounded), findsOneWidget);
    expect(find.byIcon(Icons.inventory_2_rounded), findsOneWidget);

    expect(find.text('Stone'), findsOneWidget);
    expect(find.text('Galleys'), findsOneWidget);
    expect(find.text('Proof'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.print_rounded));
    expect(picked, 2);
  });

  testWidgets('a sort tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Plate',
          title: 'The square of metal that is one em wide',
          meta: 'Plate · 3 reps',
          recall: 'Set',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('The square of metal that is one em wide'), findsOneWidget);
    expect(find.text('Set'), findsOneWidget);
  });
}
