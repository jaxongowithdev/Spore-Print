import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/visual_theme.dart';

Path hexPath(Offset c, double r) {
  final path = Path();
  for (var i = 0; i < 6; i++) {
    final a = -pi / 2 + i * pi / 3;
    final p = Offset(c.dx + r * cos(a), c.dy + r * sin(a));
    if (i == 0) {
      path.moveTo(p.dx, p.dy);
    } else {
      path.lineTo(p.dx, p.dy);
    }
  }
  path.close();
  return path;
}

class _HexClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => hexPath(Offset(size.width / 2, size.height / 2), min(size.width, size.height) / 2);
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// =====================================================================
//  Background — wax paper + honeycomb
// =====================================================================

class StarDust extends StatelessWidget {
  final Widget child;
  const StarDust({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _CombPainter(dark: dark))),
        child,
      ],
    );
  }
}

class _CombPainter extends CustomPainter {
  final bool dark;
  _CombPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? VisualTheme.night : VisualTheme.canvas,
    );

    final stroke = Paint()
      ..color = dark
          ? VisualTheme.nova.withValues(alpha: 0.10)
          : VisualTheme.nova.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    const r = 16.0;
    final h = r * sqrt(3);
    var row = 0;
    for (var y = -r; y < size.height + r * 2; y += h * 0.75) {
      final ox = row.isOdd ? r * 1.5 : 0.0;
      for (var x = -r * 2 + ox; x < size.width + r * 2; x += r * 3) {
        canvas.drawPath(hexPath(Offset(x, y), r), stroke);
      }
      row++;
    }

    final wash = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          VisualTheme.sun.withValues(alpha: dark ? 0.10 : 0.18),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 90));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, 90), wash);
  }

  @override
  bool shouldRepaint(covariant _CombPainter old) => old.dark != dark;
}

// =====================================================================
//  Bottom navigation — floating honeycomb pill
// =====================================================================

class OrbitDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;
  const OrbitDock({super.key, required this.index, required this.onSelect});

  static const _labels = ['Yard', 'Hives', 'Smoke', 'Flow', 'Shed'];
  static const _icons = [
    Icons.grass_rounded,
    Icons.grid_view_rounded,
    Icons.air_rounded,
    Icons.water_drop_rounded,
    Icons.cottage_rounded,
  ];
  static const _tints = [
    VisualTheme.nova,
    VisualTheme.sky,
    VisualTheme.flare,
    VisualTheme.mint,
    VisualTheme.plum,
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      child: Material(
        color: dark ? VisualTheme.nightSurface : VisualTheme.plum,
        elevation: 10,
        shadowColor: VisualTheme.plum.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(28),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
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
                      onWax: !dark,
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
  final bool onWax;
  const _DockItem({
    required this.icon,
    required this.label,
    required this.tint,
    required this.active,
    required this.onTap,
    required this.onWax,
  });

  @override
  Widget build(BuildContext context) {
    final idle = onWax ? Colors.white.withValues(alpha: 0.55) : VisualTheme.nightInk.withValues(alpha: 0.42);
    final lit = onWax ? VisualTheme.sun : tint;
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
            style: VisualTheme.tag(9, color: active ? lit : idle, w: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: active ? 10 : 0,
            height: active ? 10 : 0,
            child: active
                ? CustomPaint(painter: _HexFillPainter(color: lit))
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _HexFillPainter extends CustomPainter {
  final Color color;
  _HexFillPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      hexPath(Offset(size.width / 2, size.height / 2), min(size.width, size.height) / 2),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _HexFillPainter old) => old.color != color;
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
          SizedBox(
            width: 16,
            height: 16,
            child: CustomPaint(painter: _HexFillPainter(color: VisualTheme.nova)),
          ),
          const SizedBox(width: 8),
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
//  Stamp tag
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
      padding: EdgeInsets.symmetric(horizontal: icon == null ? 10 : 8, vertical: 4),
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
//  Comb tile — honey rule on the right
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
            ? Border(
                right: BorderSide(color: VisualTheme.nova.withValues(alpha: dark ? 0.7 : 1), width: 4),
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

/// A stat cell: hex stamp, then number, then label.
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
          ClipPath(
            clipper: _HexClipper(),
            child: Container(
              width: 34,
              height: 34,
              color: tint.withValues(alpha: 0.18),
              child: Icon(icon, size: 16, color: tint),
            ),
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
//  Hex gauge + meter bar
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
        painter: _HexPainter(
          value: value.clamp(0.0, 1.0),
          color: color,
          stroke: stroke,
          track: dark ? const Color(0x33FFFFFF) : const Color(0x33E6A317),
        ),
        child: center == null ? null : Center(child: center),
      ),
    );
  }
}

class _HexPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color track;
  final double stroke;
  _HexPainter({required this.value, required this.color, required this.track, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final path = hexPath(
      Offset(size.width / 2, size.height / 2),
      (min(size.width, size.height) - stroke) / 2,
    );
    final base = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, base);

    if (value <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * value), arc);
    }
  }

  @override
  bool shouldRepaint(covariant _HexPainter old) =>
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
      borderRadius: BorderRadius.circular(99),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: dark ? const Color(0x33FFFFFF) : const Color(0x33E6A317),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

// =====================================================================
//  Cell row and Hive tile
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
          padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
          decoration: BoxDecoration(
            color: VisualTheme.surfaceOf(context),
            borderRadius: BorderRadius.circular(VisualTheme.rL),
            boxShadow: VisualTheme.softShadow(dark),
            border: Border(
              right: BorderSide(color: accent, width: 4),
            ),
          ),
          child: Row(
            children: [
              ClipPath(
                clipper: _HexClipper(),
                child: Container(
                  width: 40,
                  height: 40,
                  color: accent.withValues(alpha: 0.18),
                  child: Center(
                    child: Text(
                      kind.isEmpty ? '?' : kind.characters.first.toUpperCase(),
                      style: VisualTheme.display(18, color: accent),
                    ),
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
          Text('$track · $filled/$target cells',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.body(12, color: VisualTheme.mutedOf(context))),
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
            ClipPath(
              clipper: _HexClipper(),
              child: Container(
                width: 72,
                height: 72,
                color: tint.withValues(alpha: 0.14),
                child: Icon(icon, size: 30, color: tint),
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
