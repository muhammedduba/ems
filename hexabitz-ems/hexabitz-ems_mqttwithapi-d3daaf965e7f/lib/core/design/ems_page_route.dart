import 'package:material_ui/material_ui.dart';

import 'ems_motion.dart';

/// Page transition used for every screen: the old page fades back while the
/// new one rises a few pixels, scales up from 98.5% and fades in ("fade
/// through"), so moving between dashboard sections feels like one surface.
class EmsPageRoute<T> extends MaterialPageRoute<T> {
  EmsPageRoute({required super.builder, super.settings});

  @override
  Duration get transitionDuration => EmsMotion.page;

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 380);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    return EmsFadeThrough(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

class EmsPageTransitionsBuilder extends PageTransitionsBuilder {
  const EmsPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context,
      Animation<double> animation, Animation<double> secondaryAnimation,
      Widget child) {
    return EmsFadeThrough(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

class EmsFadeThrough extends StatelessWidget {
  const EmsFadeThrough({
    super.key,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  static final Animatable<double> _inFade = CurveTween(
      curve: const Interval(0.22, 0.8, curve: Curves.easeOut));
  static final Animatable<double> _inMove =
      CurveTween(curve: const Interval(0.12, 1, curve: EmsMotion.settle));
  static final Animatable<double> _outFade =
      CurveTween(curve: const Interval(0, 0.32, curve: Curves.easeIn));

  @override
  Widget build(BuildContext context) {
    if (EmsMotion.reduced(context)) return child;
    return AnimatedBuilder(
      animation: Listenable.merge([animation, secondaryAnimation]),
      child: child,
      builder: (context, child) {
        final inFade = _inFade.evaluate(animation);
        final inMove = _inMove.evaluate(animation);
        final out = _outFade.evaluate(secondaryAnimation);
        final reversing = animation.status == AnimationStatus.reverse;
        return Opacity(
          opacity: (reversing ? Curves.easeOut.transform(animation.value) : inFade) *
              (1 - out),
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - inMove)),
            child: Transform.scale(
              scale: (0.985 + 0.015 * inMove) * (1 - 0.012 * out),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
