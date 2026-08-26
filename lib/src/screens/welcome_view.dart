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
      'Lumen Tray',
      'A memory-training lab for the darkroom. Trays hold the topic, frames hold the picture that makes a fact stick.',
      Icons.camera_roll_rounded,
      VisualTheme.nova,
    ),
    (
      'Trays',
      'One tray per topic — camera parts, film stocks, chemistry. Set a target and fill it with frames.',
      Icons.view_agenda_rounded,
      VisualTheme.sky,
    ),
    (
      'Frames and anchors',
      'The front is what you get asked. The anchor is the odd picture that answers it. Add a photo if it helps.',
      Icons.photo_rounded,
      VisualTheme.flare,
    ),
    (
      'Expose, then grade',
      'The expose queues your weakest frames first. Flip, say the answer out loud, and grade yourself honestly.',
      Icons.shutter_speed_rounded,
      VisualTheme.rose,
    ),
    (
      'Stays in the locker',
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
      name: 'Camera regulars',
      code: 'LMN-01',
      room: 'Cameras',
      shelf: 'Shoot',
      capacity: 8,
    ));

    const seeds = [
      ('A box that clicks then waits', 'Shutter — a blink that lasts 1/125 of a second.', 'Image'),
      ('A glass eye that gets smaller when it is bright', 'Aperture — a pupil squinting in the sun.', 'Story'),
      ('The number that says how grainy the night will look', 'ISO — a volume knob for light, and for noise.', 'Number'),
      ('A window you look through, not the one that takes the picture', 'Viewfinder — a letterbox you press your eyebrow to.', 'Sketch'),
      ('The wheel that chooses how long the blink lasts', 'Shutter speed — a tap vs a long sip of light.', 'Image'),
      ('A curtain that keeps stray light off the film', 'Lens hood — a baseball cap for the glass.', 'Story'),
      ('The lever you wind after every shot', 'Advance — a typewriter carriage returning one frame.', 'Sketch'),
      ('A little window showing 24, then 25', 'Frame counter — a odometer that counts blinks.', 'Number'),
    ];

    for (final s in seeds) {
      await storage.createItem(InventoryItemModel(
        containerId: missionId,
        name: s.$1,
        category: s.$3,
        notes: s.$2,
        condition: 'Latent',
        quantity: 0,
        keywords: 'camera, starter',
        estimatedValue: VisualTheme.recallStrength('Latent') * 100,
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
                            width: 118,
                            height: 88,
                            decoration: BoxDecoration(
                              color: p.$4,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: p.$4.withValues(alpha: 0.32),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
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
                          borderRadius: BorderRadius.circular(4),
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
                        : const Text('Start with the camera pack'),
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
