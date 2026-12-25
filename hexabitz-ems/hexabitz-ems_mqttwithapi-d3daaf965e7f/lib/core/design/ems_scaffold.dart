import 'package:material_ui/material_ui.dart';

import '../shared_widgets/credit_footer.dart';
import '../shared_widgets/side_menu.dart';
import 'ems_motion.dart';
import 'ems_tokens.dart';

/// Screen frame: a calm top bar with the page title and its actions, the
/// page body and the credit line. On wide windows the side menu lives in
/// [EmsAppShell]; on narrow ones it opens as a drawer from the menu button.
class EmsScaffold extends StatelessWidget {
  const EmsScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions = const [],
    this.showFooter = true,
    this.floatingActionButton,
    this.leading,
  });

  final String title;
  final Widget body;
  final List<Widget> actions;
  final bool showFooter;
  final Widget? floatingActionButton;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final wide = EmsBreakpoints.wide(context);
    final page = SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EmsTopBar(
              title: title,
              actions: actions,
              showMenu: !wide,
              leading: leading),
          Expanded(child: body),
          if (showFooter) const CreditFooter(),
        ],
      ),
    );
    return Scaffold(
      backgroundColor: EmsColors.canvas,
      drawer: wide ? null : const SideMenu(),
      floatingActionButton: floatingActionButton,
      body: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The same Hero on every page keeps the menu perfectly still
                // while the page beside it transitions.
                const Hero(
                  tag: 'ems-side-menu',
                  transitionOnUserGestures: true,
                  child: SideMenu(inDrawer: false),
                ),
                Expanded(child: page),
              ],
            )
          : page,
    );
  }
}

class EmsTopBar extends StatelessWidget {
  const EmsTopBar({
    super.key,
    required this.title,
    this.actions = const [],
    this.showMenu = false,
    this.leading,
  });

  final String title;
  final List<Widget> actions;
  final bool showMenu;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final compact = EmsBreakpoints.compactWidth(context);
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(compact ? 8 : 24, 12, compact ? 8 : 20, 4),
      child: SizedBox(
        height: 52,
        child: Row(
          children: [
            if (showMenu)
              Builder(
                builder: (context) => Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6),
                  child: EmsIconAction(
                    icon: Icons.menu_rounded,
                    tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                    onTap: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
              ),
            if (leading != null) leading!,
            Expanded(
              child: EmsEntrance(
                key: ValueKey(title),
                offset: const Offset(0, 8),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontSize: compact ? 20 : 24,
                        letterSpacing: -0.2,
                      ),
                ),
              ),
            ),
            for (var i = 0; i < actions.length; i++)
              EmsEntrance(
                index: i + 2,
                offset: const Offset(0, 6),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 6),
                  child: actions[i],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Round icon button used in the top bar and toolbars.
class EmsIconAction extends StatelessWidget {
  const EmsIconAction({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.color,
    this.badge,
    this.child,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final String? tooltip;
  final Color? color;
  final Widget? badge;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    Widget w = Pressable(
      onTap: onTap,
      pressedScale: 0.9,
      child: _HoverCircle(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            child ?? Icon(icon, size: 22, color: color ?? EmsColors.inkSoft),
            if (badge != null) PositionedDirectional(top: 6, end: 6, child: badge!),
          ],
        ),
      ),
    );
    if (tooltip != null) w = Tooltip(message: tooltip!, child: w);
    return w;
  }
}

class _HoverCircle extends StatefulWidget {
  const _HoverCircle({required this.child});
  final Widget child;
  @override
  State<_HoverCircle> createState() => _HoverCircleState();
}

class _HoverCircleState extends State<_HoverCircle> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: EmsMotion.fast,
        curve: EmsMotion.settle,
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: _h ? EmsColors.surface : EmsColors.surface.withValues(alpha: 0.0),
          shape: BoxShape.circle,
          border: Border.all(color: _h ? EmsColors.line : Colors.transparent),
          boxShadow: _h ? EmsShadows.card : const [],
        ),
        child: widget.child,
      ),
    );
  }
}
