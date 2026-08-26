import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/visual_theme.dart';

// =====================================================================
//  Background — gelatin paper + film grain + sprocket ghosts
// =====================================================================

class StarDust extends StatelessWidget {
  final Widget child;
  const StarDust({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _GrainPainter(dark: dark))),
        child,
      ],
    );
  }
}

class _GrainPainter extends CustomPainter {
  final bool dark;
  _GrainPainter({required this.dark});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = dark ? VisualTheme.night : VisualTheme.canvas,
    );

    final wash = Paint()
      ..shader = RadialGradient(
        colors: [
          VisualTheme.nova.withValues(alpha: dark ? 0.18 : 0.10),
          VisualTheme.nova.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: Offset(size.width * 0.85, size.height * 0.12), radius: size.width * 0.55));
    canvas.drawRect(Offset.zero & size, wash);

    final rnd = Random(21);
    final grain = Paint()..color = dark
        ? Colors.white.withValues(alpha: 0.06)
        : VisualTheme.ink.withValues(alpha: 0.05);
    for (var i = 0; i < 140; i++) {
      canvas.drawCircle(
        Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
        rnd.nextDouble() * 1.2,
        grain,
      );
    }

    final hole = Paint()
      ..color = dark
          ? Colors.white.withValues(alpha: 0.08)
          : VisualTheme.ink.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (var y = 18.0; y < size.height; y += 22) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(10, y, 9, 12), const Radius.circular(2)),
        hole,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(size.width - 19, y, 9, 12), const Radius.circular(2)),
        hole,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GrainPainter old) => old.dark != dark;
}

// =====================================================================
//  Bottom navigation — floating film strip
// =====================================================================

class OrbitDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onSelect;
  const OrbitDock({super.key, required this.index, required this.onSelect});

  static const _labels = ['Lab', 'Trays', 'Expose', 'Density', 'Locker'];
  static const _icons = [
    Icons.camera_roll_rounded,
    Icons.view_agenda_rounded,
    Icons.shutter_speed_rounded,
    Icons.contrast_rounded,
    Icons.checkroom_rounded,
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
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: dark ? VisualTheme.nightSurface : VisualTheme.ink,
            borderRadius: BorderRadius.circular(16),
            boxShadow: VisualTheme.softShadow(dark),
          ),
          child: Row(
            children: [
              _SprocketColumn(),
              Expanded(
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
              _SprocketColumn(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SprocketColumn extends StatelessWidget {
  const _SprocketColumn();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          4,
          (_) => Container(
            width: 7,
            height: 9,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(1.5),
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
  const _DockItem({
    required this.icon,
    required this.label,
    required this.tint,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final idle = Colors.white.withValues(alpha: 0.42);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: active ? tint : idle),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            style: VisualTheme.tag(8.5, color: active ? tint : idle, w: FontWeight.w800),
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
          Icon(Icons.camera_rounded, size: 15, color: VisualTheme.nova),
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
      padding: EdgeInsets.symmetric(horizontal: icon == null ? 9 : 7, vertical: 4),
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
//  Frame tile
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
                top: BorderSide(color: VisualTheme.nova.withValues(alpha: dark ? 0.7 : 1), width: 3),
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

/// A stat frame: rounded stamp, then number, then label.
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
            width: 36,
            height: 28,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            ),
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
//  C-arc gauge + meter bar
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
        painter: _ArcPainter(
          value: value.clamp(0.0, 1.0),
          color: color,
          stroke: stroke,
          track: dark ? const Color(0x33FFFFFF) : const Color(0x22E85D04),
        ),
        child: center == null ? null : Center(child: center),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color track;
  final double stroke;
  _ArcPainter({required this.value, required this.color, required this.track, required this.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, size.width - stroke, size.height - stroke);
    const sweep = 1.5 * pi;
    const start = 0.75 * pi;
    final base = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, start, sweep, false, base);

    if (value <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, start, sweep * value, false, arc);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) =>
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
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: height,
        backgroundColor: dark ? const Color(0x33FFFFFF) : const Color(0x22E85D04),
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

// =====================================================================
//  Frame row and Tray tile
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
              top: BorderSide(color: accent, width: 3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 36,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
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
            size: 48,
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
          Text('$track · $filled/$target frames',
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
            Container(
              width: 92,
              height: 68,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: tint.withValues(alpha: 0.35), width: 1.5),
              ),
              child: Icon(icon, size: 32, color: tint),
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
