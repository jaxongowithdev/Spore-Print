import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/visual_theme.dart';

// =====================================================================
//  Background — warm flour washes + speckle dust
// =====================================================================

class StarDust extends StatelessWidget {
  final Widget child;
  const StarDust({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _FlourPainter(dark: dark))),
        child,
      ],
    );
  }
}

class _FlourPainter extends CustomPainter {
  final bool dark;
  _FlourPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? VisualTheme.night : VisualTheme.canvas,
    );

    void wash(Offset c, double r, Color color) {
      canvas.drawOval(
        Rect.fromCenter(center: c, width: r * 2.1, height: r * 1.35),
        Paint()
          ..shader = RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    final a = dark ? 0.18 : 0.28;
    wash(Offset(size.width * 0.88, size.height * 0.08), size.width * 0.48,
        VisualTheme.nova.withValues(alpha: a));
    wash(Offset(size.width * 0.08, size.height * 0.42), size.width * 0.42,
        VisualTheme.flare.withValues(alpha: a * 0.65));
    wash(Offset(size.width * 0.72, size.height * 0.88), size.width * 0.55,
        VisualTheme.mint.withValues(alpha: a * 0.5));

    final rnd = Random(21);
    final dust = Paint()
      ..color = dark
          ? Colors.white.withValues(alpha: 0.08)
          : VisualTheme.ink.withValues(alpha: 0.07);
    for (var i = 0; i < 140; i++) {
      final w = rnd.nextDouble() * 2.4 + 0.4;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
          width: w,
          height: w * (0.4 + rnd.nextDouble() * 0.7),
        ),
        dust,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FlourPainter old) => old.dark != dark;
}

// =====================================================================
//  Bottom navigation — baker's shelf, labels always visible
// =====================================================================

class OrbitDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;
  const OrbitDock({super.key, required this.index, required this.onSelect});

  static const _labels = ['Bench', 'Batches', 'Oven', 'Yield', 'Pantry'];
  static const _icons = [
    Icons.bakery_dining_rounded,
    Icons.inventory_2_rounded,
    Icons.local_fire_department_rounded,
    Icons.equalizer_rounded,
    Icons.kitchen_rounded,
  ];
  static const _tints = [
    VisualTheme.nova,
    VisualTheme.mint,
    VisualTheme.flare,
    VisualTheme.sky,
    VisualTheme.plum,
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            color: dark ? VisualTheme.nightSurface : VisualTheme.surface,
            borderRadius: BorderRadius.circular(14),
            boxShadow: VisualTheme.softShadow(dark),
            border: Border(
              top: BorderSide(
                color: dark ? const Color(0x33E08A5A) : const Color(0x33B4532A),
                width: 2.5,
              ),
            ),
          ),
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
                  ),
                ),
            ],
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
  const _DockItem({
    required this.icon,
    required this.label,
    required this.tint,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final idle = dark
        ? VisualTheme.nightInk.withValues(alpha: 0.42)
        : VisualTheme.muted.withValues(alpha: 0.7);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        decoration: BoxDecoration(
          color: active ? tint.withValues(alpha: dark ? 0.22 : 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: active ? tint : idle),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              style: VisualTheme.tag(9, color: active ? tint : idle, w: FontWeight.w700),
            ),
          ],
        ),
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
            width: 3,
            height: 16,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: VisualTheme.nova,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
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
//  Small ticket tag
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
      padding: EdgeInsets.symmetric(horizontal: icon == null ? 9 : 8, vertical: 4),
      decoration: BoxDecoration(
        color: solid ? color : color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(VisualTheme.rS),
        border: solid ? null : Border.all(color: color.withValues(alpha: 0.28), width: 1),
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
//  Ticket tile — baker's slip with optional left stripe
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
    final body = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: fill ?? VisualTheme.surfaceOf(context),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: fill == null ? VisualTheme.softShadow(dark) : null,
        border: fill == null
            ? Border.all(
                color: dark ? const Color(0x22E08A5A) : const Color(0x18B4532A),
              )
            : null,
      ),
      child: child,
    );
    if (onTap == null) return body;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: body,
    );
  }
}

/// A stat ticket: number on the right, label + icon on the left.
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
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 17, color: tint),
              ),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(value,
                    style: VisualTheme.display(26, color: VisualTheme.inkOf(context))),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.body(13, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
          if (caption != null) ...[
            const SizedBox(height: 2),
            Text(caption!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: VisualTheme.body(11, color: tint, w: FontWeight.w700)),
          ],
        ],
      ),
    );
  }
}

// =====================================================================
//  Ring gauge + meter bar
// =====================================================================

class RingGauge extends StatelessWidget {
  final double value; // 0..1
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
        painter: _RingPainter(
          value: value.clamp(0.0, 1.0),
          color: color,
          stroke: stroke,
          track: dark ? const Color(0x33FFFFFF) : const Color(0x1AB4532A),
        ),
        child: center == null ? null : Center(child: center),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color track;
  final double stroke;
  _RingPainter({required this.value, required this.color, required this.track, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, size.width - stroke, size.height - stroke);
    final base = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.square;
    canvas.drawArc(rect, 0.85 * pi, 1.3 * pi, false, base);

    if (value <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.square;
    canvas.drawArc(rect, 0.85 * pi, 1.3 * pi * value, false, arc);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}

class MeterBar extends StatelessWidget {
  final double value; // 0..1
  final Color color;
  final double height;
  const MeterBar({super.key, required this.value, required this.color, this.height = 7});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: dark ? const Color(0x33FFFFFF) : const Color(0x1AB4532A),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

// =====================================================================
//  Card tile (list row) and Batch tile (grid ticket)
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
        child: Container(
          decoration: BoxDecoration(
            color: VisualTheme.surfaceOf(context),
            borderRadius: BorderRadius.circular(VisualTheme.rL),
            boxShadow: VisualTheme.softShadow(dark),
            border: Border.all(
              color: dark ? const Color(0x22E08A5A) : const Color(0x18B4532A),
            ),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 6,
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(VisualTheme.rL),
                      bottomLeft: Radius.circular(VisualTheme.rL),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(kind.toUpperCase(),
                                  style: VisualTheme.tag(10, color: accent)),
                              const SizedBox(height: 4),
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
                                        height: 5,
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
                ),
              ],
            ),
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
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(VisualTheme.rL)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TinyPill(label: code, color: accent, icon: VisualTheme.trackIcon(track)),
                const SizedBox(height: 12),
                Text(name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: VisualTheme.heading(16, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('$track · $filled/$target cards',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: VisualTheme.body(12, color: VisualTheme.mutedOf(context))),
                const SizedBox(height: 12),
                MeterBar(value: pct, color: accent, height: 6),
                const SizedBox(height: 6),
                Text('${(pct * 100).round()}% of target',
                    style: VisualTheme.tag(10, color: accent)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Empty state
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
            Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 36, color: tint),
            ),
            const SizedBox(height: 18),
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
