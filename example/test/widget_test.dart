import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the glade dock shows five tabs and reports taps', (tester) async {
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

    expect(find.byIcon(Icons.park_rounded), findsOneWidget);
    expect(find.byIcon(Icons.hub_rounded), findsOneWidget);
    expect(find.byIcon(Icons.vpn_key_rounded), findsOneWidget);
    expect(find.byIcon(Icons.blur_on_rounded), findsOneWidget);
    expect(find.byIcon(Icons.backpack_rounded), findsOneWidget);

    expect(find.text('Glade'), findsOneWidget);
    expect(find.text('Patches'), findsOneWidget);
    expect(find.text('Key'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.vpn_key_rounded));
    expect(picked, 2);
  });

  testWidgets('a find tile renders its recall level', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: VisualTheme.lightTheme,
      home: Scaffold(
        body: CueTile(
          kind: 'Photo',
          title: 'A honeycomb sponge in a burnt woodlot',
          meta: 'Photo · 3 reps',
          recall: 'Gill',
          accent: VisualTheme.flare,
          onTap: () {},
        ),
      ),
    ));

    expect(find.text('A honeycomb sponge in a burnt woodlot'), findsOneWidget);
    expect(find.text('Gill'), findsOneWidget);
  });
}
