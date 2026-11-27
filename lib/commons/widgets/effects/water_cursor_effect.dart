import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../utils/constants/colors.dart';

/// Subtle "sea wave" wake that follows the mouse.
///
/// The cursor drags a flowing ribbon behind it, made of a few layered wavy
/// lines (water crests + a thin foam line). Each line undulates with a
/// travelling sine wave whose amplitude spreads out towards the tail, then
/// fades — like the wake behind something moving through water.
///
/// Drawn on its own layer above [child] and ignores pointer input, so it
/// never blocks clicks. Mouse-only (nothing on touch), disabled when the
/// platform requests reduced motion, and the ticker stops when idle.
class WaterCursorEffect extends StatefulWidget {
  const WaterCursorEffect({super.key, required this.child});

  final Widget child;

  @override
  State<WaterCursorEffect> createState() => _WaterCursorEffectState();
}

class _TrailPoint {
  _TrailPoint(this.pos, this.born);

  final Offset pos;
  final Duration born;
}

class _WaterCursorEffectState extends State<WaterCursorEffect>
    with SingleTickerProviderStateMixin {
  /// How long a point of the wake lives.
  static const _life = Duration(milliseconds: 750);

  /// How quickly the wake's head eases toward the cursor (0..1 per frame).
  static const _follow = 0.32;

  late final Ticker _ticker = createTicker(_onTick);
  final ValueNotifier<int> _frame = ValueNotifier(0);

  final List<_TrailPoint> _trail = [];
  Duration _now = Duration.zero;
  Offset? _target; // actual cursor
  Offset? _head; // eased head of the wake (smooths jittery mouse input)

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent e) {
    if (e.kind != PointerDeviceKind.mouse) return;
    _target = e.localPosition;
    _head ??= e.localPosition;
    if (!_ticker.isActive) {
      _now = Duration.zero;
      _trail.clear(); // timestamps are relative to the ticker start
      _ticker.start();
    }
  }

  void _onExit(PointerExitEvent e) {
    _target = null; // let the wake drain away
  }

  void _onTick(Duration elapsed) {
    _now = elapsed;

    // Ease the head toward the cursor and lay down wake points.
    final target = _target;
    final head = _head;
    if (target != null && head != null) {
      final next = Offset.lerp(head, target, _follow)!;
      if (_trail.isEmpty || (next - _trail.last.pos).distance > 1.5) {
        _trail.add(_TrailPoint(next, _now));
      }
      _head = next;
    }

    _trail.removeWhere((p) => _now - p.born > _life);
    _frame.value++;

    final settled =
        target == null || head == null || (head - target).distance < 0.5;
    if (_trail.isEmpty && settled) {
      if (target == null) _head = null;
      _ticker.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return widget.child;
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      opaque: false,
      onHover: _onHover,
      onExit: _onExit,
      child: Stack(
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _WavePainter(
                    state: this,
                    repaint: _frame,
                    isDark: isDark,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One wavy line of the wake.
class _WaveLayer {
  const _WaveLayer({
    required this.color,
    required this.alpha,
    required this.width,
    required this.amplitude,
    required this.phase,
    required this.side,
  });

  final Color color;
  final double alpha; // peak opacity at the head
  final double width; // stroke width at the head
  final double amplitude; // max sideways swing at the tail (px)
  final double phase; // phase offset so layers don't overlap
  final double side; // constant sideways offset (spreads the crests)
}

class _WavePainter extends CustomPainter {
  _WavePainter({
    required this.state,
    required Listenable repaint,
    required this.isDark,
  }) : super(repaint: repaint);

  final _WaterCursorEffectState state;
  final bool isDark;

  static const _wavelength = 0.055; // radians per px along the wake
  static const _speed = 7.0; // radians per second the wave travels

  // Parallel crests (like 〰〰〰): nearly the same phase so they ripple
  // together instead of crossing, fanning out a little towards the tail.
  List<_WaveLayer> get _layers => [
    // Soft water body under the crests.
    _WaveLayer(
      color: MyColors.accent,
      alpha: isDark ? 0.16 : 0.13,
      width: 16,
      amplitude: 9,
      phase: 0.25,
      side: 0,
    ),
    _WaveLayer(
      color: MyColors.secondary,
      alpha: isDark ? 0.42 : 0.34,
      width: 2.6,
      amplitude: 11,
      phase: 0,
      side: -9,
    ),
    _WaveLayer(
      color: MyColors.accent,
      alpha: isDark ? 0.50 : 0.40,
      width: 3,
      amplitude: 11,
      phase: 0.35,
      side: 0,
    ),
    _WaveLayer(
      color: MyColors.accent,
      alpha: isDark ? 0.34 : 0.28,
      width: 2.2,
      amplitude: 11,
      phase: 0.7,
      side: 9,
    ),
    // Thin foam line riding the middle crest.
    _WaveLayer(
      color: isDark ? const Color(0xFFE0F7FF) : const Color(0xFF7DD3FC),
      alpha: isDark ? 0.30 : 0.40,
      width: 1,
      amplitude: 11,
      phase: 0.35,
      side: -2,
    ),
  ];

  /// Number of fading sections each line is drawn in. Each section is one
  /// smooth path (no overlapping translucent caps → no "beads").
  static const _sections = 10;

  @override
  void paint(Canvas canvas, Size size) {
    final trail = state._trail;
    if (trail.length < 3) return;

    final now = state._now;
    final life = _WaterCursorEffectState._life.inMicroseconds.toDouble();
    final t = now.inMicroseconds / 1e6;

    // Walk from the head (newest) to the tail, accumulating arc length.
    final n = trail.length;
    final pts = List<Offset>.generate(n, (i) => trail[n - 1 - i].pos);
    final ages = List<double>.generate(
      n,
      (i) =>
          ((now - trail[n - 1 - i].born).inMicroseconds / life).clamp(0.0, 1.0),
    );
    final arc = List<double>.filled(n, 0);
    for (var i = 1; i < n; i++) {
      arc[i] = arc[i - 1] + (pts[i] - pts[i - 1]).distance;
    }

    // Smoothed normals (perpendicular to the direction of travel).
    final normals = List<Offset>.filled(n, Offset.zero);
    var lastNormal = const Offset(0, 1);
    for (var i = 0; i < n; i++) {
      final a = pts[math.max(0, i - 3)];
      final b = pts[math.min(n - 1, i + 3)];
      final d = b - a;
      if (d.distance > 0.001) {
        lastNormal = Offset(-d.dy, d.dx) / d.distance;
      }
      normals[i] = lastNormal;
    }

    for (final layer in _layers) {
      // Displaced points for this crest.
      final wave = List<Offset>.generate(n, (i) {
        final u = ages[i]; // 0 at the head, 1 at the tail
        // Calm at the cursor, swelling as the wake trails away.
        final grow = math.sin(math.min(1.0, u * 1.6) * math.pi / 2);
        final swing =
            math.sin(arc[i] * _wavelength - t * _speed + layer.phase) *
                layer.amplitude *
                grow +
            layer.side * grow;
        return pts[i] + normals[i] * swing;
      });

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.butt
        ..strokeJoin = StrokeJoin.round;

      for (var s = 0; s < _sections; s++) {
        final from = (s * (n - 1) / _sections).floor();
        final to = ((s + 1) * (n - 1) / _sections).ceil().clamp(0, n - 1);
        if (to - from < 1) continue;

        final u = ages[((from + to) / 2).round()];
        final fade = math.pow(1 - u, 1.5).toDouble();
        if (fade <= 0.01) continue;

        final path = Path()..moveTo(wave[from].dx, wave[from].dy);
        for (var i = from + 1; i <= to; i++) {
          // Quadratic smoothing through midpoints.
          final mid = Offset.lerp(wave[i - 1], wave[i], 0.5)!;
          path.quadraticBezierTo(
            wave[i - 1].dx,
            wave[i - 1].dy,
            mid.dx,
            mid.dy,
          );
        }
        path.lineTo(wave[to].dx, wave[to].dy);

        paint
          ..strokeWidth = lerpDouble(layer.width, layer.width * 0.3, u)!
          ..color = layer.color.withValues(alpha: layer.alpha * fade);
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.isDark != isDark;
}
