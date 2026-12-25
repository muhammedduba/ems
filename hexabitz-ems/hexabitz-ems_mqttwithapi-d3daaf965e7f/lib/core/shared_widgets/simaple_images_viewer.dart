import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Background slideshow: each picture drifts and zooms very slowly (Ken
/// Burns) and dissolves into the next one.
class SimpleImagesViewer extends StatefulWidget {
  final List<String> imagesSource;
  final Duration duration;
  const SimpleImagesViewer(
      {Key? key, required this.imagesSource, required this.duration})
      : super(key: key);

  @override
  State<SimpleImagesViewer> createState() => _SimpleImagesViewerState();
}

class _SimpleImagesViewerState extends State<SimpleImagesViewer> {
  int _pos = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.duration, (timer) {
      setState(() {
        _pos = (_pos + 1) % widget.imagesSource.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 1800),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      layoutBuilder: (current, previous) => Stack(
        fit: StackFit.expand,
        children: [...previous, if (current != null) current],
      ),
      child: _KenBurns(
        key: ValueKey(_pos),
        duration: widget.duration + const Duration(seconds: 2),
        reverse: _pos.isOdd,
        child: Image.asset(widget.imagesSource[_pos], fit: BoxFit.cover),
      ),
    );
  }
}

class _KenBurns extends StatefulWidget {
  const _KenBurns({super.key, required this.child, required this.duration, this.reverse = false});
  final Widget child;
  final Duration duration;
  final bool reverse;
  @override
  State<_KenBurns> createState() => _KenBurnsState();
}

class _KenBurnsState extends State<_KenBurns> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: widget.duration)..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_c.value);
        final dx = (widget.reverse ? -1 : 1) * 0.02 * (t - 0.5);
        return ClipRect(
          child: Transform.scale(
            scale: 1.04 + 0.08 * t,
            child: FractionalTranslation(translation: Offset(dx, 0), child: child),
          ),
        );
      },
    );
  }
}
