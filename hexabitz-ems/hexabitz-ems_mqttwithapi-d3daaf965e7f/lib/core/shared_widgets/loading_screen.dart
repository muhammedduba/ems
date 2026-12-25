import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';

/// Loading state: three energy arcs (electricity, water, gas) chase each
/// other around a soft ring, with the "Loading" label breathing below.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: EmsEntrance(
          delay: const Duration(milliseconds: 120),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const EmsEnergyLoader(size: 56),
              const SizedBox(height: 18),
              EmsTicker(
                builder: (context, s) => Opacity(
                  opacity: 0.55 + 0.45 * (0.5 + 0.5 * math.sin(s * 3)),
                  child: Text(
                    StringsManager.loading.tr(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: EmsColors.muted,
                          letterSpacing: 0.3,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmsEnergyLoader extends StatelessWidget {
  const EmsEnergyLoader({super.key, this.size = 48, this.strokeWidth = 4});
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: EmsTicker(
        builder: (context, s) => CustomPaint(
          painter: _ArcsPainter(s, strokeWidth),
        ),
      ),
    );
  }
}

class _ArcsPainter extends CustomPainter {
  _ArcsPainter(this.t, this.stroke);
  final double t;
  final double stroke;

  static const _colors = [EmsColors.electricity, EmsColors.water, EmsColors.gas];

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - stroke;
    final track = Paint()
      ..color = EmsColors.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(c, r, track);
    for (var i = 0; i < 3; i++) {
      final phase = t * 2.4 + i * 2 * math.pi / 3;
      final sweep = 0.55 + 0.35 * (0.5 + 0.5 * math.sin(t * 2.2 + i));
      final p = Paint()
        ..color = _colors[i]
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = stroke;
      canvas.drawArc(Rect.fromCircle(center: c, radius: r), phase, sweep, false, p);
    }
  }

  @override
  bool shouldRepaint(_ArcsPainter old) => old.t != t;
}
