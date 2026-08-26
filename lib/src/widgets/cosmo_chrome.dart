import 'package:flutter/material.dart';
import '../utils/visual_theme.dart';

// =====================================================================
//  Background — cotton paper + hairline proof rules
// =====================================================================

class StarDust extends StatelessWidget {
  final Widget child;
  const StarDust({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _ProofSheetPainter(dark: dark))),
        child,
      ],
    );
  }
}

class _ProofSheetPainter extends CustomPainter {
  final bool dark;
  _ProofSheetPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? VisualTheme.night : VisualTheme.canvas,
    );

    final rule = Paint()
      ..color = dark
          ? VisualTheme.nightInk.withValues(alpha: 0.06)
          : VisualTheme.plum.withValues(alpha: 0.10)
      ..strokeWidth = 1;

    for (var y = 28.0; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), rule);
    }

    final margin = Paint()
      ..color = VisualTheme.nova.withValues(alpha: dark ? 0.18 : 0.22)
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset(18, 0), Offset(18, size.height), margin);

    final tick = Paint()
      ..color = VisualTheme.flare.withValues(alpha: dark ? 0.16 : 0.20)
      ..strokeWidth = 1;
    for (final x in [size.width * 0.33, size.width * 0.66]) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), tick);
    }
  }

  @override
  bool shouldRepaint(covariant _ProofSheetPainter old) => old.dark != dark;
}

// =====================================================================
//  Bottom navigation — flush chase rail
// =====================================================================

class OrbitDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;
  const OrbitDock({super.key, required this.index, required this.onSelect});

  static const _labels = ['Stone', 'Galleys', 'Proof', 'Impression', 'Chase'];
  static const _icons = [
    Icons.layers_rounded,
    Icons.view_agenda_rounded,
    Icons.print_rounded,
    Icons.equalizer_rounded,
    Icons.inventory_2_rounded,
  ];
  static const _tints = [
    VisualTheme.nova,
    VisualTheme.sky,
    VisualTheme.flare,
    VisualTheme.mint,
    VisualTheme.sun,
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: dark ? VisualTheme.nightSurface : VisualTheme.plum,
      elevation: 0,
      child: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: VisualTheme.nova, width: 3),
            ),
          ),
          child: SizedBox(
            height: 62,
            child: Row(
              children: [
                for (var i = 0; i < 5; i++)
                  Expanded(
                    child: _DockItem(
                      icon: _icons[i],
                      label: _labels[i],
                      tint: _tints[i],
                      active: i == index,
                      onTap: () => onSelect(i),
                      onPaper: !dark,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color tint;
  final bool active;
  final VoidCallback onTap;
  final bool onPaper;
  const _DockItem({
    required this.icon,
    required this.label,
    required this.tint,
    required this.active,
    required this.onTap,
    required this.onPaper,
  });

  @override
  Widget build(BuildContext context) {
    final idle = onPaper ? Colors.white.withValues(alpha: 0.48) : VisualTheme.nightInk.withValues(alpha: 0.40);
    final lit = onPaper ? VisualTheme.sun : tint;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: active ? lit : idle),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            style: VisualTheme.tag(8.5, color: active ? lit : idle, w: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: active ? 18 : 0,
            height: 3,
            color: active ? VisualTheme.nova : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Section header
// =====================================================================

class SectionHead extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final EdgeInsets padding;
  const SectionHead({
    super.key,
    required this.title,
    this.action,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(2, 24, 2, 10),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 10,
            height: 10,
            color: VisualTheme.nova,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title,
                style: VisualTheme.heading(18, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
          ),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Row(
                children: [
                  Text(action!, style: VisualTheme.heading(13, color: VisualTheme.nova)),
                  const SizedBox(width: 2),
                  const Icon(Icons.chevron_right_rounded, size: 18, color: VisualTheme.nova),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Stamp tag — type slug
// =====================================================================

class TinyPill extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;
  final bool solid;
  const TinyPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.solid = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: icon == null ? 8 : 7, vertical: 4),
      decoration: BoxDecoration(
        color: solid ? color : color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(VisualTheme.rS),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: solid ? Colors.white : color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.tag(10.5, color: solid ? Colors.white : color),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Galley tile — hairline rule + type-high left bar
// =====================================================================

class BentoTile extends StatelessWidget {
  final Widget child;
  final Color? fill;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final double radius;
  const BentoTile({
    super.key,
    required this.child,
    this.fill,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.radius = VisualTheme.rL,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final body = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        children: [
          Container(
            padding: padding.add(
              fill == null ? const EdgeInsets.only(left: 5) : EdgeInsets.zero,
            ),
            decoration: BoxDecoration(
              color: fill ?? VisualTheme.surfaceOf(context),
              boxShadow: fill == null ? VisualTheme.softShadow(dark) : null,
              border: fill == null
                  ? Border.all(
                      color: dark
                          ? VisualTheme.nightInk.withValues(alpha: 0.18)
                          : VisualTheme.plum.withValues(alpha: 0.28),
                      width: 1,
                    )
                  : null,
            ),
            child: child,
          ),
          if (fill == null)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(width: 5, color: VisualTheme.nova),
            ),
        ],
      ),
    );
    if (onTap == null) return body;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: body,
    );
  }
}

/// A stat sort: type slug, then number, then label.
class StatBento extends StatelessWidget {
  final String value;
  final String label;
  final String? caption;
  final IconData icon;
  final Color tint;
  final VoidCallback? onTap;
  const StatBento({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    required this.tint,
    this.caption,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BentoTile(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            color: tint.withValues(alpha: 0.16),
            child: Icon(icon, size: 16, color: tint),
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value,
                style: VisualTheme.display(28, color: VisualTheme.inkOf(context))),
          ),
          const SizedBox(height: 2),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.body(13, color: VisualTheme.mutedOf(context), w: FontWeight.w700)),
          if (caption != null) ...[
            const SizedBox(height: 2),
            Text(caption!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VisualTheme.body(11, color: tint, w: FontWeight.w800)),
          ],
        ],
      ),
    );
  }
}

// =====================================================================
//  Platen gauge + meter bar
// =====================================================================

class RingGauge extends StatelessWidget {
  final double value;
  final double size;
  final double stroke;
  final Color color;
  final Widget? center;
  const RingGauge({
    super.key,
    required this.value,
    required this.color,
    this.size = 62,
    this.stroke = 7,
    this.center,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PlatenPainter(
          value: value.clamp(0.0, 1.0),
          color: color,
          stroke: stroke,
          track: dark ? const Color(0x33FFFFFF) : const Color(0x331A1512),
        ),
        child: center == null ? null : Center(child: center),
      ),
    );
  }
}

class _PlatenPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color track;
  final double stroke;
  _PlatenPainter({required this.value, required this.color, required this.track, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final inset = stroke;
    final rect = Rect.fromLTWH(inset, inset, size.width - stroke * 2, size.height - stroke * 2);

    final frame = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(rect, frame);

    if (value > 0) {
      final h = rect.height * value;
      final fill = Rect.fromLTWH(rect.left, rect.bottom - h, rect.width, h);
      canvas.drawRect(fill, Paint()..color = color.withValues(alpha: 0.55));
    }

    final mark = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square;
    const tick = 6.0;
    canvas.drawLine(Offset(rect.left, rect.top), Offset(rect.left + tick, rect.top), mark);
    canvas.drawLine(Offset(rect.left, rect.top), Offset(rect.left, rect.top + tick), mark);
    canvas.drawLine(Offset(rect.right, rect.top), Offset(rect.right - tick, rect.top), mark);
    canvas.drawLine(Offset(rect.right, rect.top), Offset(rect.right, rect.top + tick), mark);
  }

  @override
  bool shouldRepaint(covariant _PlatenPainter old) =>
      old.value != value || old.color != color || old.track != track;
}

class MeterBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;
  const MeterBar({super.key, required this.value, required this.color, this.height = 7});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: dark ? const Color(0x33FFFFFF) : const Color(0x331A1512),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

// =====================================================================
//  Sort row and Galley tile
// =====================================================================

class CueTile extends StatelessWidget {
  final String kind;
  final String title;
  final String meta;
  final String? recall;
  final Color accent;
  final VoidCallback onTap;
  final Widget? trailing;
  const CueTile({
    super.key,
    required this.kind,
    required this.title,
    required this.meta,
    required this.accent,
    required this.onTap,
    this.recall,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(VisualTheme.rL),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(VisualTheme.rL),
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(17, 12, 10, 12),
                decoration: BoxDecoration(
                  color: VisualTheme.surfaceOf(context),
                  boxShadow: VisualTheme.softShadow(dark),
                  border: Border.all(
                    color: dark
                        ? VisualTheme.nightInk.withValues(alpha: 0.18)
                        : VisualTheme.plum.withValues(alpha: 0.28),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 36,
                      color: accent.withValues(alpha: 0.16),
                      child: Center(
                        child: Text(
                          kind.isEmpty ? '?' : kind.characters.first.toUpperCase(),
                          style: VisualTheme.display(18, color: accent),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: VisualTheme.heading(16,
                                  color: VisualTheme.inkOf(context), w: FontWeight.w700)),
                          const SizedBox(height: 3),
                          Text(meta,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: VisualTheme.body(12.5, color: VisualTheme.mutedOf(context))),
                          if (recall != null) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                TinyPill(
                                    label: recall!,
                                    color: VisualTheme.getConditionColor(recall!)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: MeterBar(
                                    value: VisualTheme.recallStrength(recall!),
                                    color: VisualTheme.getConditionColor(recall!),
                                    height: 4,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (trailing != null) trailing!,
                  ],
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Container(width: 5, color: accent),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MissionTile extends StatelessWidget {
  final String code;
  final String name;
  final String track;
  final int filled;
  final int target;
  final Color accent;
  final VoidCallback onTap;
  const MissionTile({
    super.key,
    required this.code,
    required this.name,
    required this.track,
    required this.filled,
    required this.target,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = target == 0 ? 0.0 : (filled / target).clamp(0.0, 1.0);
    return BentoTile(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TinyPill(label: code, color: accent, icon: VisualTheme.trackIcon(track)),
          const SizedBox(height: 12),
          RingGauge(
            value: pct,
            color: accent,
            size: 52,
            stroke: 5,
            center: Text('$filled',
                style: VisualTheme.display(14, color: VisualTheme.inkOf(context))),
          ),
          const SizedBox(height: 10),
          Text(name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.heading(15, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('$track · $filled/$target sorts',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.body(12, color: VisualTheme.mutedOf(context))),
        ],
      ),
    );
  }
}

// =====================================================================
//  Empty state — composing stick
// =====================================================================

class EmptyOrbit extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color tint;
  const EmptyOrbit({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
    this.tint = VisualTheme.nova,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(34, 20, 34, 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 128,
              height: 44,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(color: tint, width: 3),
                        right: BorderSide(color: tint, width: 3),
                        bottom: BorderSide(color: tint, width: 3),
                      ),
                    ),
                  ),
                  Icon(icon, size: 22, color: tint),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(title,
                textAlign: TextAlign.center,
                style: VisualTheme.heading(21, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(body,
                textAlign: TextAlign.center,
                style: VisualTheme.body(14.5, color: VisualTheme.mutedOf(context))),
            if (actionLabel != null) ...[
              const SizedBox(height: 22),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
