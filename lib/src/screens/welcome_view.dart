import 'package:flutter/material.dart';
import '../database/storage_manager.dart';
import '../models/container_model.dart';
import '../models/inventory_item_model.dart';
import '../utils/visual_theme.dart';
import '../widgets/cosmo_chrome.dart';
import 'dashboard_view.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  final PageController _pageController = PageController();
  int _page = 0;
  bool _seeding = false;

  static const _pages = [
    (
      'Kiln Slip',
      'A memory-training studio for clay. Kilns hold the topic, wares hold the picture that makes a pot stick.',
      Icons.brush_rounded,
      VisualTheme.nova,
    ),
    (
      'Kilns',
      'One kiln per topic — form, firing, defects. Set a target and fill it with wares.',
      Icons.meeting_room_rounded,
      VisualTheme.sky,
    ),
    (
      'Wares and anchors',
      'The front is what you get asked. The anchor is the odd picture that answers it. Add a photo if it helps.',
      Icons.edit_rounded,
      VisualTheme.flare,
    ),
    (
      'Fire, then grade',
      'The fire queues your weakest wares first. Flip, say the answer out loud, and grade yourself honestly.',
      Icons.local_fire_department_rounded,
      VisualTheme.rose,
    ),
    (
      'Stays in the cupboard',
      'No account, no signal, no tracking. Everything lives on this phone and exports as one file whenever you want.',
      Icons.lock_rounded,
      VisualTheme.plum,
    ),
  ];

  Future<void> _finish({bool seed = false}) async {
    setState(() => _seeding = seed);
    final storage = StorageManager.instance;
    try {
      if (seed) await _seedStarterPack(storage);
      final prefs = await storage.getPreferences();
      await storage.updatePreferences(prefs.copyWith(showOnboarding: false));
    } catch (e) {
      debugPrint('Onboarding finish error: $e');
    }
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => DashboardView(onSettingsChanged: () {})),
    );
  }

  Future<void> _seedStarterPack(StorageManager storage) async {
    final missionId = await storage.createContainer(ContainerModel(
      name: 'Studio regulars',
      code: 'KLN-01',
      room: 'Form',
      shelf: 'Throw',
      capacity: 8,
    ));

    const seeds = [
      ('A wall that goes straight up from the wheel', 'Cylinder — a chimney of clay, even thickness all the way.', 'Image'),
      ('A curve that holds soup', 'Bowl — a nest opened by the ribs of your fingers.', 'Story'),
      ('A cylinder with a place for tea', 'Mug — a cylinder that learned to be held.', 'Sketch'),
      ('A pulled strap of clay on the side', 'Handle — a ribbon stretched until it wants to spring back.', 'Image'),
      ('A disc that sits on a pot', 'Lid — a hat with a flange so it does not slide off.', 'Story'),
      ('A ring the pot stands on', 'Foot — a little wall that lifts the belly off the table.', 'Sketch'),
      ('A tube that pours', 'Spout — a beak pinched from the rim.', 'Image'),
      ('A snake of clay stacked in rings', 'Coil — sausages of clay, each one a new storey.', 'Number'),
    ];

    for (final s in seeds) {
      await storage.createItem(InventoryItemModel(
        containerId: missionId,
        name: s.$1,
        category: s.$3,
        notes: s.$2,
        condition: 'Leather',
        quantity: 0,
        keywords: 'form, starter',
        estimatedValue: VisualTheme.recallStrength('Leather') * 100,
      ));
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = _page == _pages.length - 1;

    return Scaffold(
      body: StarDust(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _seeding ? null : () => _finish(),
                    child: const Text('Skip'),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemCount: _pages.length,
                    itemBuilder: (context, i) {
                      final p = _pages[i];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(),
                          Container(
                            width: 108,
                            height: 78,
                            decoration: BoxDecoration(
                              color: p.$4,
                              borderRadius: BorderRadius.circular(VisualTheme.rXL),
                            ),
                            child: Icon(p.$3, size: 44, color: Colors.white),
                          ),
                          const SizedBox(height: 32),
                          Text('PAGE ${i + 1} OF ${_pages.length}',
                              style: VisualTheme.tag(11, color: p.$4)),
                          const SizedBox(height: 10),
                          Text(p.$1,
                              style: VisualTheme.display(36,
                                  color: VisualTheme.inkOf(context))),
                          const SizedBox(height: 14),
                          Text(p.$2,
                              style: VisualTheme.body(16,
                                  color: VisualTheme.mutedOf(context))),
                          const Spacer(),
                        ],
                      );
                    },
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < _pages.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.only(right: 6),
                        width: i == _page ? 22 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _page
                              ? _pages[_page].$4
                              : VisualTheme.mutedOf(context).withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                if (last) ...[
                  FilledButton(
                    onPressed: _seeding ? null : () => _finish(seed: true),
                    style: FilledButton.styleFrom(
                      backgroundColor: VisualTheme.mint,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(56),
                    ),
                    child: _seeding
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                                strokeWidth: 2.4, color: Colors.white),
                          )
                        : const Text('Start with the studio pack'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: _seeding ? null : () => _finish(),
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52)),
                    child: const Text('Start empty'),
                  ),
                ] else
                  FilledButton(
                    onPressed: () => _pageController.nextPage(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: _pages[_page].$4,
                      minimumSize: const Size.fromHeight(56),
                    ),
                    child: const Text('Next'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
