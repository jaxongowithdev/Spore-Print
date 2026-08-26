import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/visual_theme.dart';

// =====================================================================
//  Background — field-notebook grid + sedimentary bands
// =====================================================================

class StarDust extends StatelessWidget {
  final Widget child;
  const StarDust({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _StrataPainter(dark: dark))),
        child,
      ],
    );
  }
}

class _StrataPainter extends CustomPainter {
  final bool dark;
  _StrataPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? VisualTheme.night : VisualTheme.canvas,
    );

    final bandPaint = Paint()..style = PaintingStyle.fill;
    final bands = [
      (0.00, VisualTheme.nova.withValues(alpha: dark ? 0.10 : 0.08)),
      (0.18, VisualTheme.sky.withValues(alpha: dark ? 0.07 : 0.06)),
      (0.42, VisualTheme.mint.withValues(alpha: dark ? 0.06 : 0.05)),
      (0.68, VisualTheme.flare.withValues(alpha: dark ? 0.07 : 0.05)),
    ];
    for (final b in bands) {
      bandPaint.color = b.$2;
      canvas.drawRect(Rect.fromLTWH(0, size.height * b.$1, size.width, size.height * 0.22), bandPaint);
    }

    final grid = Paint()
      ..color = dark ? const Color(0x14FFFFFF) : const Color(0x142C5F7C)
      ..strokeWidth = 1;
    const step = 28.0;
    for (var x = 0.0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = 0.0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
  }

  @override
  bool shouldRepaint(covariant _StrataPainter old) => old.dark != dark;
}

// =====================================================================
//  Bottom navigation — flush granite bar, rust underline on active
// =====================================================================

class OrbitDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;
  const OrbitDock({super.key, required this.index, required this.onSelect});

  static const _labels = ['Field', 'Sites', 'Split', 'Assay', 'Shed'];
  static const _icons = [
    Icons.terrain_rounded,
    Icons.layers_rounded,
    Icons.hardware_rounded,
    Icons.analytics_rounded,
    Icons.warehouse_rounded,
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
    return Material(
      color: dark ? VisualTheme.nightSurface : VisualTheme.surface,
      child: SafeArea(
        top: false,
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: dark ? const Color(0x337BA3BC) : const Color(0x332C5F7C),
                width: 1,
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
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: 3,
            color: active ? tint : Colors.transparent,
          ),
          const Spacer(),
          Icon(icon, size: 22, color: active ? tint : idle),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            style: VisualTheme.tag(9, color: active ? tint : idle, w: FontWeight.w700),
          ),
          const SizedBox(height: 8),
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
          Transform.rotate(
            angle: pi / 4,
            child: Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(right: 10),
              color: VisualTheme.nova,
            ),
          ),
          Expanded(
            child: Text(title,
                style: VisualTheme.heading(17, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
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
//  Field tag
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
      padding: EdgeInsets.symmetric(horizontal: icon == null ? 8 : 7, vertical: 3),
      decoration: BoxDecoration(
        color: solid ? color : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(VisualTheme.rS),
        border: Border.all(color: color.withValues(alpha: solid ? 0 : 0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: solid ? Colors.white : color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: VisualTheme.tag(10, color: solid ? Colors.white : color),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Stratum tile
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
                color: dark ? const Color(0x337BA3BC) : const Color(0x332C5F7C),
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

/// A stat block: label first, then a large number, then a thin stratum bar.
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
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(height: 4, color: tint),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 16, color: tint),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: VisualTheme.tag(10, color: VisualTheme.mutedOf(context))),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(value,
                      style: VisualTheme.display(28, color: VisualTheme.inkOf(context))),
                ),
                if (caption != null) ...[
                  const SizedBox(height: 4),
                  Text(caption!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: VisualTheme.body(11, color: tint, w: FontWeight.w600)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  Diamond gauge + meter bar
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
        painter: _DiamondPainter(
          value: value.clamp(0.0, 1.0),
          color: color,
          stroke: stroke,
          track: dark ? const Color(0x33FFFFFF) : const Color(0x332C5F7C),
        ),
        child: center == null ? null : Center(child: center),
      ),
    );
  }
}

class _DiamondPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color track;
  final double stroke;
  _DiamondPainter({required this.value, required this.color, required this.track, required this.stroke});

  Path _diamond(Size size) {
    final p = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = (size.width - stroke) / 2;
    p.moveTo(cx, cy - r);
    p.lineTo(cx + r, cy);
    p.lineTo(cx, cy + r);
    p.lineTo(cx - r, cy);
    p.close();
    return p;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _diamond(size);
    canvas.drawPath(
      path,
      Paint()
        ..color = track
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeJoin = StrokeJoin.miter,
    );
    if (value <= 0) return;
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, size.height * (1 - value), size.width, size.height * value));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeJoin = StrokeJoin.miter,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DiamondPainter old) =>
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
      borderRadius: BorderRadius.circular(1),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: dark ? const Color(0x33FFFFFF) : const Color(0x332C5F7C),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

// =====================================================================
//  Specimen row and Site tile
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
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(VisualTheme.rL),
        child: Container(
          decoration: BoxDecoration(
            color: VisualTheme.surfaceOf(context),
            borderRadius: BorderRadius.circular(VisualTheme.rL),
            boxShadow: VisualTheme.softShadow(dark),
            border: Border.all(
              color: dark ? const Color(0x337BA3BC) : const Color(0x332C5F7C),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(height: 4, color: accent),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 8, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(kind.toUpperCase(), style: VisualTheme.tag(10, color: accent)),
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
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Container(height: 5, color: accent.withValues(alpha: 0.55))),
              Expanded(child: Container(height: 5, color: accent)),
              Expanded(child: Container(height: 5, color: accent.withValues(alpha: 0.75))),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TinyPill(label: code, color: accent, icon: VisualTheme.trackIcon(track)),
                const SizedBox(height: 10),
                Text(name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: VisualTheme.heading(15, color: VisualTheme.inkOf(context), w: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('$track · $filled/$target chips',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: VisualTheme.body(12, color: VisualTheme.mutedOf(context))),
                const SizedBox(height: 10),
                MeterBar(value: pct, color: accent, height: 5),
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
            Transform.rotate(
              angle: pi / 4,
              child: Container(
                width: 64,
                height: 64,
                color: tint.withValues(alpha: 0.14),
                child: Transform.rotate(
                  angle: -pi / 4,
                  child: Icon(icon, size: 30, color: tint),
                ),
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
