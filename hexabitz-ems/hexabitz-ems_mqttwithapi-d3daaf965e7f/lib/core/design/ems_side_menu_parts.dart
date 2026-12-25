import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../routes/routes.dart';
import '../strings_manager/strings_manager.dart';
import 'ems_motion.dart';
import 'ems_nav.dart';
import 'ems_tokens.dart';

/// Which route each side menu entry opens (same numbers as [selectedItem]).
const Map<int, String> kMenuRoutes = {
  0: AppRoutes.DASHBOARD_PAGE,
  1: AppRoutes.CONSUMPTIONS_PAGE,
  2: AppRoutes.ANALYSIS_PAGE,
  3: AppRoutes.ZONING_DIAGRAM_ROUTE,
  4: AppRoutes.SETTINGS_PAGE,
  5: AppRoutes.ZONING_CITY_ROUTE,
  6: AppRoutes.ZONING_BUILDING_ROUTE,
  7: AppRoutes.ZONING_COMMON_LOCATION_ROUTE,
  8: AppRoutes.ZONING_FLOOR_ROUTE,
  9: AppRoutes.ZONING_SECTION_ROUTE,
  10: AppRoutes.ZONING_APARTMENT_ROUTE,
  11: AppRoutes.ZONING_MDB_ROUTE,
  12: AppRoutes.ZONING_SMDB_ROUTE,
  13: AppRoutes.ZONING_DB_ROUTE,
  14: AppRoutes.METER_ROUTE,
  15: AppRoutes.METER_TYPE_ROUTE,
  16: AppRoutes.INTERFACE_ROUTE,
  17: AppRoutes.REAGINGS_ROUTE,
  18: AppRoutes.TAG_ROUTE,
  19: AppRoutes.PARAMETER_ROUTE,
  20: AppRoutes.PARAMETER_GROUP_ROUTE,
  21: AppRoutes.PARAMETER_UNIT_ROUTE,
  22: AppRoutes.Reporting_HISTORY_PAGE,
  23: AppRoutes.Reporting_SETTINGS_PAGE,
  24: AppRoutes.Current_Report_PAGE,
  25: AppRoutes.PROFILE_PAGE,
  26: AppRoutes.USERS_PAGE,
  27: AppRoutes.PERMISSIONS_PAGE,
  28: AppRoutes.THEME_PAGE,
  30: AppRoutes.Notifications_PAGE,
  31: AppRoutes.ABOUT_PAGE,
};

/// Routes that show no side menu.
const Set<String> kMenuLessRoutes = {
  AppRoutes.SPLASH_SCREEN_ROUTE,
  AppRoutes.SIGN_IN_PAGE,
};

/// Routes opened from another page (they keep the parent entry selected).
const Map<String, int> kRouteParents = {
  AppRoutes.Current_PDF_PAGE: 24,
  AppRoutes.Current_DOWNLOAD_PDF_PAGE: 24,
};

bool _isSelected(int index, String? route) {
  if (route == null) return false;
  return kMenuRoutes[index] == route || kRouteParents[route] == index;
}

/// The menu intro (items sliding in one by one) plays once per session.
bool _introPlayed = false;
double _savedScroll = 0;
final Map<String, bool> _savedOpen = {};

class EmsSideMenuFrame extends StatefulWidget {
  const EmsSideMenuFrame({super.key, required this.children, this.inDrawer = true});

  final List<Widget> children;
  final bool inDrawer;

  @override
  State<EmsSideMenuFrame> createState() => _EmsSideMenuFrameState();
}

class _EmsSideMenuFrameState extends State<EmsSideMenuFrame> {
  late final bool _intro = !_introPlayed;
  late final ScrollController _scroll =
      ScrollController(initialScrollOffset: _savedScroll);

  @override
  void initState() {
    super.initState();
    _introPlayed = true;
    _scroll.addListener(() => _savedScroll = _scroll.offset);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final children = widget.children;
    final inDrawer = widget.inDrawer;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final body = DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [EmsColors.night, Color(0xFF09121E)],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _MenuHeader(),
            Expanded(
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                child: ListView(
                  controller: _scroll,
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
                  children: [
                    for (var i = 0; i < children.length; i++)
                      if (_intro || inDrawer)
                        EmsEntrance(
                          index: i,
                          delay: const Duration(milliseconds: 80),
                          offset: Offset(rtl ? 14 : -14, 0),
                          scale: 1,
                          child: children[i],
                        )
                      else
                        children[i],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (inDrawer) {
      return Drawer(
        backgroundColor: EmsColors.night,
        shape: const RoundedRectangleBorder(),
        child: body,
      );
    }
    return SizedBox(width: 272, child: Material(color: EmsColors.night, child: body));
  }
}

class _MenuHeader extends StatelessWidget {
  const _MenuHeader();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(22, 22, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EmsEntrance(
            offset: const Offset(0, 6),
            child: SizedBox(
              height: 34,
              child: SvgPicture.asset(
                'assets/images/svg/eco_build_Logo.svg',
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                alignment: AlignmentDirectional.centerStart.resolve(Directionality.of(context)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            StringsManager.energy_management_system.tr(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: EmsColors.nightMuted,
                  letterSpacing: 0.4,
                ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: EmsColors.nightLine),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatefulWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.index,
    required this.gap,
  }) : super(key: key);

  final String title, svgSrc;
  final double gap;

  /// The number [selectedItem] uses for this entry.
  final int index;

  @override
  State<DrawerListTile> createState() => _DrawerListTileState();
}

class _DrawerListTileState extends State<DrawerListTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final nested = widget.gap > 16;
    return ValueListenableBuilder<String?>(
      valueListenable: EmsNav.current,
      builder: (context, route, _) {
        final selected = _isSelected(widget.index, route);
        final fg = selected
            ? Colors.white
            : (_hover ? Colors.white : EmsColors.nightText);
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 1.5),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hover = true),
            onExit: (_) => setState(() => _hover = false),
            child: Pressable(
              pressedScale: 0.975,
              onTap: () => _onTap(context),
              child: AnimatedContainer(
                duration: EmsMotion.base,
                curve: EmsMotion.settle,
                height: nested ? 40 : 44,
                padding: EdgeInsetsDirectional.only(start: nested ? 12 : 12, end: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(EmsRadius.sm),
                  color: selected
                      ? EmsColors.brand.withValues(alpha: 0.16)
                      : (_hover ? EmsColors.nightRaised : Colors.transparent),
                  border: Border.all(
                    color: selected
                        ? EmsColors.brand.withValues(alpha: 0.28)
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: EmsMotion.base,
                      curve: EmsMotion.pop,
                      width: 3,
                      height: selected ? 18 : 0,
                      margin: const EdgeInsetsDirectional.only(end: 9),
                      decoration: BoxDecoration(
                        color: EmsColors.brand,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    if (!nested)
                      SvgPicture.asset(
                        widget.svgSrc,
                        height: 17,
                        width: 17,
                        colorFilter: ColorFilter.mode(
                            selected ? EmsColors.brand : fg, BlendMode.srcIn),
                      )
                    else
                      AnimatedContainer(
                        duration: EmsMotion.base,
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected ? EmsColors.brand : EmsColors.nightMuted,
                        ),
                      ),
                    SizedBox(width: nested ? 12 : 13),
                    Expanded(
                      child: AnimatedDefaultTextStyle(
                        duration: EmsMotion.fast,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                              color: fg,
                              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                              fontSize: nested ? 13.5 : 14,
                            ),
                        child: Text(widget.title,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _onTap(BuildContext context) {
    _menuTap?.call(context, widget.index);
  }
}

/// Set by side_menu.dart so tiles can reach [selectedItem].
void Function(BuildContext context, int index)? _menuTap;
set menuTapHandler(void Function(BuildContext, int) f) => _menuTap = f;

class DrawerExpansionTile extends StatefulWidget {
  const DrawerExpansionTile({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.children,
  }) : super(key: key);

  final String title, svgSrc;
  final List<Widget> children;

  @override
  State<DrawerExpansionTile> createState() => _DrawerExpansionTileState();
}

class _DrawerExpansionTileState extends State<DrawerExpansionTile> {
  bool? get _open => _savedOpen[widget.title];
  set _open(bool? v) => _savedOpen[widget.title] = v ?? false;
  bool _hover = false;

  bool _hasSelected(String? route) => widget.children
      .whereType<DrawerListTile>()
      .any((t) => _isSelected(t.index, route));

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: EmsNav.current,
      builder: (context, route, _) {
        final active = _hasSelected(route);
        final open = _open ?? active;
        final fg = active || _hover ? Colors.white : EmsColors.nightText;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 1.5),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hover = true),
                onExit: (_) => setState(() => _hover = false),
                child: Pressable(
                  pressedScale: 0.975,
                  onTap: () => setState(() => _open = !open),
                  child: AnimatedContainer(
                    duration: EmsMotion.base,
                    curve: EmsMotion.settle,
                    height: 44,
                    padding: const EdgeInsetsDirectional.only(start: 24, end: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(EmsRadius.sm),
                      color: _hover ? EmsColors.nightRaised : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          widget.svgSrc,
                          height: 17,
                          width: 17,
                          colorFilter: ColorFilter.mode(
                              active ? EmsColors.brand : fg, BlendMode.srcIn),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  color: fg,
                                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                ),
                          ),
                        ),
                        AnimatedRotation(
                          turns: open ? 0.25 : 0,
                          duration: EmsMotion.base,
                          curve: EmsMotion.settle,
                          child: Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.chevron_left_rounded
                                : Icons.chevron_right_rounded,
                            size: 18,
                            color: EmsColors.nightMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ClipRect(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 420),
                curve: EmsMotion.settle,
                alignment: Alignment.topCenter,
                child: open
                    ? Padding(
                        padding: const EdgeInsetsDirectional.only(start: 31, bottom: 4),
                        child: DecoratedBox(
                          decoration: const BoxDecoration(
                            border: BorderDirectional(
                              start: BorderSide(color: EmsColors.nightLine, width: 1.2),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(start: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (var i = 0; i < widget.children.length; i++)
                                  EmsEntrance(
                                    index: i,
                                    offset: const Offset(0, -6),
                                    scale: 1,
                                    duration: EmsMotion.base,
                                    child: widget.children[i],
                                  ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ),
          ],
        );
      },
    );
  }
}
