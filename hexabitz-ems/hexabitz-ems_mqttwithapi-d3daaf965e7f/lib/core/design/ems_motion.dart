import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';

/// Motion language: soft, quick to start, long gentle settle (iOS-like).
class EmsMotion {
  EmsMotion._();

  static const Duration quick = Duration(milliseconds: 160);
  static const Duration fast = Duration(milliseconds: 240);
  static const Duration base = Duration(milliseconds: 360);
  static const Duration slow = Duration(milliseconds: 560);
  static const Duration page = Duration(milliseconds: 520);

  /// Expo-out: leaves fast and settles slowly.
  static const Curve settle = Cubic(0.16, 1, 0.3, 1);

  /// Emphasized (Material 3 / iOS sheet like).
  static const Curve emphasized = Cubic(0.2, 0, 0, 1);

  /// A light overshoot used for pops and toggles.
  static const Curve pop = Cubic(0.34, 1.36, 0.64, 1);

  static const Curve exit = Cubic(0.4, 0, 1, 1);

  /// Time between items of a staggered list.
  static const Duration stagger = Duration(milliseconds: 45);

  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Fades, rises and un-blurs its child once, when it is first built.
class EmsEntrance extends StatefulWidget {
  const EmsEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.offset = const Offset(0, 14),
    this.scale = 0.985,
    this.duration = EmsMotion.slow,
  });

  final Widget child;

  /// Position in a staggered group; each step waits [EmsMotion.stagger].
  final int index;
  final Duration delay;
  final Offset offset;
  final double scale;
  final Duration duration;

  @override
  State<EmsEntrance> createState() => _EmsEntranceState();
}

class _EmsEntranceState extends State<EmsEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _t =
      CurvedAnimation(parent: _c, curve: EmsMotion.settle);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final wait = widget.delay +
        EmsMotion.stagger * (widget.index.clamp(0, 14));
    if (wait == Duration.zero) {
      _c.forward();
    } else {
      _timer = Timer(wait, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (EmsMotion.reduced(context)) _c.value = 1;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) {
        final v = _t.value;
        final o = Curves.easeOut.transform(_c.value.clamp(0, 1));
        return Opacity(
          opacity: o,
          child: Transform.translate(
            offset: widget.offset * (1 - v),
            child: Transform.scale(
              scale: widget.scale + (1 - widget.scale) * v,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Gives any child a soft press (scale down) and a hover lift.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.97,
    this.hoverLift = 0,
    this.borderRadius,
    this.cursor = SystemMouseCursors.click,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final double hoverLift;
  final BorderRadius? borderRadius;
  final MouseCursor cursor;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      cursor: enabled ? widget.cursor : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapCancel: enabled ? () => setState(() => _down = false) : null,
        onTapUp: enabled ? (_) => setState(() => _down = false) : null,
        onTap: widget.onTap,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _hover && enabled ? widget.hoverLift : 0),
          duration: EmsMotion.base,
          curve: EmsMotion.settle,
          builder: (context, lift, child) =>
              Transform.translate(offset: Offset(0, -lift), child: child),
          child: AnimatedScale(
            scale: _down ? widget.pressedScale : 1,
            duration: _down ? EmsMotion.quick : EmsMotion.base,
            curve: _down ? Curves.easeOut : EmsMotion.pop,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Counts up from 0 (or from the last value) to [value].
class EmsCountUp extends StatelessWidget {
  const EmsCountUp({
    super.key,
    required this.value,
    this.style,
    this.duration = const Duration(milliseconds: 1100),
    this.decimals = 0,
    this.suffix = '',
  });

  final num value;
  final TextStyle? style;
  final Duration duration;
  final int decimals;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: EmsMotion.reduced(context) ? Duration.zero : duration,
      curve: EmsMotion.settle,
      builder: (context, v, _) => Text(
        '${v.toStringAsFixed(decimals)}$suffix',
        style: style,
      ),
    );
  }
}

/// Runs [onFrame] every frame while mounted (for ambient motion).
class EmsTicker extends StatefulWidget {
  const EmsTicker({super.key, required this.builder});
  final Widget Function(BuildContext context, double seconds) builder;
  @override
  State<EmsTicker> createState() => _EmsTickerState();
}

class _EmsTickerState extends State<EmsTicker>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  double _s = 0;
  @override
  void initState() {
    super.initState();
    _ticker = createTicker((d) => setState(() => _s = d.inMicroseconds / 1e6))
      ..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _s);
}
