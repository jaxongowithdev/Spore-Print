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
      'Quarry Card',
      'A memory-training notebook for geology class. Sites hold the topic, chips hold the picture that makes a rock stick.',
      Icons.hexagon_rounded,
      VisualTheme.nova,
    ),
    (
      'Sites',
      'One site per topic — common igneous rocks, Mohs minerals, coastal landforms. Set a target and fill it with chips.',
      Icons.layers_rounded,
      VisualTheme.sky,
    ),
    (
      'Chips and anchors',
      'The front is what you get asked. The anchor is the odd picture that answers it. Add a photo if it helps.',
      Icons.style_rounded,
      VisualTheme.flare,
    ),
    (
      'Split, then grade',
      'The split room queues your weakest chips first. Flip, say the answer out loud, and grade yourself honestly.',
      Icons.hardware_rounded,
      VisualTheme.rose,
    ),
    (
      'Stays in the shed',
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
      name: 'Common rock types',
      code: 'QRY-01',
      room: 'Igneous',
      shelf: 'Sample',
      capacity: 8,
    ));

    const seeds = [
      (
        'Coarse crystals, salt-and-pepper look',
        'Granite — a kitchen counter of black specks in pale stone.',
        'Image'
      ),
      (
        'Dark, fine-grained volcanic rock',
        'Basalt — a pan of cooled brownie, almost black.',
        'Story'
      ),
      (
        'Fizzes with dilute acid',
        'Limestone — a chalk stick fizzing in a glass of vinegar.',
        'Hardness'
      ),
      (
        'Gritty layers you can often see',
        'Sandstone — a stacked sandwich of beach sand.',
        'Sketch'
      ),
      (
        'Limestone cooked and recrystallised',
        'Marble — a swirled bathroom tile that used to be chalk.',
        'Link'
      ),
      (
        'Glassy volcanic rock, sharp edges',
        'Obsidian — a black mirror shard from a campfire.',
        'Image'
      ),
      (
        'Light, full of frozen bubbles',
        'Pumice — a sponge that floats in the bath.',
        'Story'
      ),
      (
        'Splits into thin sheets',
        'Slate — a stack of grey roof tiles you can peel.',
        'Sketch'
      ),
    ];

    for (final s in seeds) {
      await storage.createItem(InventoryItemModel(
        containerId: missionId,
        name: s.$1,
        category: s.$3,
        notes: s.$2,
        condition: 'Chip',
        quantity: 0,
        keywords: 'rocks, starter',
        estimatedValue: VisualTheme.recallStrength('Chip') * 100,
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
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: p.$4,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: p.$4.withValues(alpha: 0.32),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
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
                        width: i == _page ? 20 : 7,
                        height: 5,
                        decoration: BoxDecoration(
                          color: i == _page
                              ? _pages[_page].$4
                              : VisualTheme.mutedOf(context).withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(1),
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
                        : const Text('Start with the rock pack'),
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
