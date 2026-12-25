import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

/// Picks the card style chosen on the Themes page (theme1, theme2, theme3).
class InfoCard extends StatelessWidget {
  const InfoCard({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeChart>(builder: (context, themeChart, child) {
      final Widget card;
      switch (themeChart.adminThemes) {
        case "theme1":
          card = MyInfoCard01(cardInfo: cardInfo);
          break;
        case "theme2":
          card = MyInfoCard02(cardInfo: cardInfo);
          break;
        case "theme3":
          card = MyInfoCard03(cardInfo: cardInfo);
          break;
        default:
          card = const SizedBox();
      }
      return AnimatedSwitcher(
        duration: EmsMotion.base,
        switchInCurve: EmsMotion.settle,
        transitionBuilder: (c, a) => FadeTransition(
          opacity: a,
          child: ScaleTransition(
              scale: Tween(begin: 0.96, end: 1.0).animate(a), child: c),
        ),
        child: KeyedSubtree(key: ValueKey(themeChart.adminThemes), child: card),
      );
    });
  }
}

/// Lifts a little and deepens its shadow under the pointer.
class _HoverLift extends StatefulWidget {
  const _HoverLift({required this.child, required this.color, required this.radius});
  final Widget child;
  final Color color;
  final double radius;
  @override
  State<_HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<_HoverLift> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: EmsMotion.base,
        curve: EmsMotion.settle,
        transform: Matrix4.translationValues(0, _h ? -4 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: _h ? 0.32 : 0.18),
              blurRadius: _h ? 34 : 22,
              offset: Offset(0, _h ? 16 : 10),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}

class MyInfoCard01 extends StatelessWidget {
  const MyInfoCard01({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    final base = cardInfo.backgroundColor ?? EmsColors.brand;
    final hsl = HSLColor.fromColor(base);
    final deep = hsl.withLightness((hsl.lightness - 0.12).clamp(0, 1)).toColor();
    final text = Theme.of(context).textTheme;
    return _HoverLift(
      color: base,
      radius: EmsRadius.lg,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(EmsRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [base, deep],
            ),
          ),
          child: Stack(
            children: [
              // Large faint icon in the corner gives the card depth.
              PositionedDirectional(
                end: -18,
                bottom: -14,
                child: Opacity(
                  opacity: 0.14,
                  child: SvgPicture.asset(
                    cardInfo.svgSrc!,
                    width: 120,
                    height: 120,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(EmsRadius.sm),
                        ),
                        child: SvgPicture.asset(
                          cardInfo.svgSrc!,
                          colorFilter: ColorFilter.mode(
                              cardInfo.color ?? Colors.white, BlendMode.srcIn),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          cardInfo.title!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium?.copyWith(
                              color: Colors.white, height: 1.2),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  EmsCountUp(
                    value: cardInfo.numOfTot ?? 0,
                    style: text.displayLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 40,
                      height: 1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ProgressLine(
                    color: Colors.white,
                    percentage: cardInfo.percentage,
                  ),
                  const SizedBox(height: 6),
                  EmsCountUp(
                    value: cardInfo.percentage ?? 0,
                    suffix: '%',
                    style: text.labelMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Thin bar that fills to [percentage] with a soft settle.
class ProgressLine extends StatelessWidget {
  const ProgressLine({
    Key? key,
    this.color = const Color(0xFF0AC0EE),
    required this.percentage,
  }) : super(key: key);

  final Color? color;
  final int? percentage;

  @override
  Widget build(BuildContext context) {
    final p = ((percentage ?? 0) / 100).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 6,
        child: Stack(
          children: [
            Container(color: color!.withValues(alpha: 0.22)),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: p),
              duration: const Duration(milliseconds: 1300),
              curve: EmsMotion.settle,
              builder: (context, v, _) => FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: v,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyInfoCard02 extends StatelessWidget {
  const MyInfoCard02({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    final c = cardInfo.backgroundColor ?? EmsColors.brand;
    return _HoverLift(
      color: EmsColors.ink.withValues(alpha: 0.4),
      radius: EmsRadius.lg,
      child: Container(
        decoration: BoxDecoration(
          color: EmsColors.surface,
          borderRadius: BorderRadius.circular(EmsRadius.lg),
          border: Border.all(color: EmsColors.line),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Soft colour glow that slowly breathes behind the icon.
            EmsTicker(
              builder: (context, s) {
                final k = 0.85 + 0.15 * (0.5 + 0.5 * math.sin(s * 1.6));
                return Container(
                  width: 150 * k,
                  height: 150 * k,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      c.withValues(alpha: 0.2),
                      c.withValues(alpha: 0),
                    ]),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 34),
              child: SvgPicture.asset(
                cardInfo.svgSrc!,
                width: 86,
                height: 86,
                colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
              ),
            ),
            PositionedDirectional(
              bottom: 18,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                decoration: BoxDecoration(
                  color: EmsColors.ink,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: EmsShadows.card,
                ),
                child: EmsCountUp(
                  value: cardInfo.numOfTot ?? 0,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 22,
                        height: 1.2,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyInfoCard03 extends StatelessWidget {
  const MyInfoCard03({
    Key? key,
    required this.cardInfo,
  }) : super(key: key);

  /// Swaps the GIFs for a flat colour; the screenshot tests set this,
  /// because the test renderer never finishes decoding an animated GIF.
  @visibleForTesting
  static bool freezeGifs = false;

  final MyTotInfo cardInfo;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return _HoverLift(
      color: EmsColors.ink.withValues(alpha: 0.6),
      radius: EmsRadius.lg,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(EmsRadius.lg),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (freezeGifs)
              ColoredBox(color: cardInfo.backgroundColor ?? EmsColors.night)
            else
              Image.asset(cardInfo.backgroundGif, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.35, 1],
                  colors: [Colors.transparent, EmsColors.night.withValues(alpha: 0.85)],
                ),
              ),
            ),
            PositionedDirectional(
              start: 16,
              end: 16,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AutoSizeText(
                    cardInfo.title!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleMedium?.copyWith(color: Colors.white),
                  ),
                  EmsCountUp(
                    value: cardInfo.numOfTot ?? 0,
                    style: text.displayLarge?.copyWith(
                        color: Colors.white, fontSize: 32, height: 1.1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
