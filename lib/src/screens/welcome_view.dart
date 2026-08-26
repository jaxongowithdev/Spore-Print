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
      'Brass Atlas',
      'A memory-training chart for places. Sheets hold the topic, pins hold the picture that makes a location stick.',
      Icons.explore_rounded,
      VisualTheme.nova,
    ),
    (
      'Sheets',
      'One sheet per topic — capitals, coastlines, river systems. Set a target and fill it with pins.',
      Icons.grid_view_rounded,
      VisualTheme.sky,
    ),
    (
      'Pins and anchors',
      'The front is what you get asked. The anchor is the odd picture that answers it. Add a photo if it helps.',
      Icons.push_pin_rounded,
      VisualTheme.flare,
    ),
    (
      'Plot, then grade',
      'The plot queues your weakest pins first. Flip, say the answer out loud, and grade yourself honestly.',
      Icons.near_me_rounded,
      VisualTheme.rose,
    ),
    (
      'Stays on the desk',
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
      name: 'Capital regulars',
      code: 'BRA-01',
      room: 'Cities',
      shelf: 'Ink',
      capacity: 8,
    ));

    const seeds = [
      ('Clock tower over a horseshoe of river', 'Prague — a clock drowning slowly in a horseshoe of water.', 'Image'),
      ('White cubes stacked on a sunlit hill', 'Lisbon — a stack of sugar cubes left out in the sun.', 'Story'),
      ('A harbour with a lion at the gate', 'Singapore — a lion sitting on a shipping crate.', 'Sketch'),
      ('Onion domes over a frozen square', 'Moscow — a cluster of boiled sweets on a winter table.', 'Color'),
      ('A red fortress beside a wide brown river', 'Delhi — a brick oven cooling next to a muddy ribbon.', 'Image'),
      ('A thin tower in a grid of canals', 'Amsterdam — a pencil standing in a box of straws.', 'Story'),
      ('Gold roof under a mountain wall', 'Kyoto — a lacquer box tucked under a green blanket.', 'Sketch'),
      ('A green dome on an island of stone', 'Florence — a tortoise shell sitting in a marble dish.', 'Image'),
    ];

    for (final s in seeds) {
      await storage.createItem(InventoryItemModel(
        containerId: missionId,
        name: s.$1,
        category: s.$3,
        notes: s.$2,
        condition: 'Fog',
        quantity: 0,
        keywords: 'capital, starter',
        estimatedValue: VisualTheme.recallStrength('Fog') * 100,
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
                            height: 108,
                            decoration: BoxDecoration(
                              color: p.$4,
                              borderRadius: BorderRadius.circular(VisualTheme.rXL),
                              boxShadow: [
                                BoxShadow(
                                  color: p.$4.withValues(alpha: 0.32),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Icon(p.$3, size: 48, color: Colors.white),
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
                        height: 6,
                        decoration: BoxDecoration(
                          color: i == _page
                              ? _pages[_page].$4
                              : VisualTheme.mutedOf(context).withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(2),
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
                      minimumSize: const Size.fromHeight(56),
                    ),
                    child: _seeding
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                                strokeWidth: 2.4, color: Colors.white),
                          )
                        : const Text('Start with the capital pack'),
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
