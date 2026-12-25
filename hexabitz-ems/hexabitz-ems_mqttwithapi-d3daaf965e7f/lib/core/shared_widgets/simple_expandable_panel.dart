import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// A section that opens and closes with a soft size + fade change.
///
/// Same parameters as before (title, header, expanded, collapsed), drawn
/// without the old `expandable` package.
class SimpleExpandablePanel extends StatefulWidget {
  final Widget expanded;
  final Widget? header;
  final Widget? collapsed;
  final String title;
  final bool initiallyExpanded;

  const SimpleExpandablePanel({
    super.key,
    required this.expanded,
    this.header,
    this.collapsed,
    required this.title,
    this.initiallyExpanded = false,
  });

  @override
  State<SimpleExpandablePanel> createState() => _SimpleExpandablePanelState();
}

class _SimpleExpandablePanelState extends State<SimpleExpandablePanel> {
  late bool _open = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final reduced = EmsMotion.reduced(context);
    final duration = reduced ? Duration.zero : EmsMotion.slow;

    final header =
        widget.header ??
        Row(
          children: [
            AnimatedContainer(
              duration: EmsMotion.base,
              curve: EmsMotion.settle,
              width: 4,
              height: 22,
              decoration: BoxDecoration(
                color: _open ? EmsColors.brand : EmsColors.lineStrong,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontFamily: 'CAIRO',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: EmsColors.ink,
                ),
              ),
            ),
            AnimatedRotation(
              turns: _open ? 0.5 : 0,
              duration: duration,
              curve: EmsMotion.settle,
              child: AnimatedContainer(
                duration: EmsMotion.base,
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _open ? EmsColors.brandSoft : EmsColors.surfaceSunk,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.expand_more_rounded,
                  size: 20,
                  color: _open ? EmsColors.brandDeep : EmsColors.muted,
                ),
              ),
            ),
          ],
        );

    return AnimatedContainer(
      duration: EmsMotion.base,
      curve: EmsMotion.settle,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: EmsColors.surface,
        borderRadius: BorderRadius.circular(EmsRadius.lg),
        border: Border.all(
          color: _open
              ? EmsColors.brand.withValues(alpha: .35)
              : EmsColors.line,
        ),
        boxShadow: _open ? EmsShadows.lifted : EmsShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Pressable(
              pressedScale: 0.99,
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: header,
              ),
            ),
            AnimatedSize(
              duration: duration,
              curve: EmsMotion.settle,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: reduced ? Duration.zero : EmsMotion.base,
                switchInCurve: EmsMotion.settle,
                switchOutCurve: EmsMotion.exit,
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, -0.02),
                      end: Offset.zero,
                    ).animate(a),
                    child: child,
                  ),
                ),
                child: _open
                    ? KeyedSubtree(
                        key: const ValueKey('open'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Divider(height: 1, color: EmsColors.line),
                            widget.expanded,
                          ],
                        ),
                      )
                    : KeyedSubtree(
                        key: const ValueKey('closed'),
                        child:
                            widget.collapsed ??
                            const SizedBox(width: double.infinity),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
