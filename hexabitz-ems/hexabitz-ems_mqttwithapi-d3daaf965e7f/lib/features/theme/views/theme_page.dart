import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/dashboard/models/MyData.dart';
import 'package:ems/features/dashboard/views/chart.dart';
import 'package:ems/features/dashboard/views/my_info_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/strings_manager/strings_manager.dart';

/// Lets the admin pick how the dashboard's two sections look.
///
/// The previews are the real dashboard widgets drawn small, so what you pick
/// is exactly what the dashboard shows.
// ignore: must_be_immutable
class ThemePage extends StatefulWidget {
  ThemePage({Key? key}) : super(key: key);
  int? numOfThemeAdmin;
  int? numOfThemeUser;
  int? numOfFormTheme;

  @override
  State<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends State<ThemePage> {
  void _pick(String key, String value) {
    StorageService().write(key, value);
    Navigator.of(context).pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
  }

  @override
  Widget build(BuildContext context) {
    return EmsScaffold(
      title: StringsManager.themes.tr(),
      body: Consumer<ThemeChart>(builder: (context, themeChart, _) {
        widget.numOfThemeAdmin =
            int.tryParse(themeChart.adminThemes.replaceAll('theme', '')) ?? 1;
        widget.numOfThemeUser =
            int.tryParse(themeChart.usersThemes.replaceAll('theme', '')) ?? 1;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              EmsEntrance(
                child: EmsPanel(
                  title: StringsManager.information_section_themes.tr(),
                  icon: Icons.space_dashboard_outlined,
                  child: _Options(
                    selected: widget.numOfThemeAdmin!,
                    count: 3,
                    preview: (n) => _InfoPreview(theme: n),
                    onPick: (n) {
                      setState(() => widget.numOfThemeAdmin = n);
                      _pick("Admin_Theme", "theme$n");
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              EmsEntrance(
                index: 3,
                child: EmsPanel(
                  title: StringsManager.meters_details_section_themes.tr(),
                  icon: Icons.donut_large_rounded,
                  child: _Options(
                    selected: widget.numOfThemeUser!,
                    count: 2,
                    preview: (n) => _MetersPreview(theme: n),
                    onPick: (n) {
                      setState(() => widget.numOfThemeUser = n);
                      _pick("Users_Theme", "theme$n");
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({
    required this.selected,
    required this.count,
    required this.preview,
    required this.onPick,
  });

  final int selected;
  final int count;
  final Widget Function(int) preview;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final mobile = Responsive.isMobile(context);
      final perRow = mobile ? 1 : (c.maxWidth > 1180 ? 3 : 2);
      final w = (c.maxWidth - 20 * (perRow - 1)) / perRow;
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: [
          for (var n = 1; n <= count; n++)
            EmsEntrance(
              index: n,
              child: SizedBox(
                width: w,
                child: _ThemeOption(
                  number: n,
                  selected: selected == n,
                  onTap: () => onPick(n),
                  child: preview(n),
                ),
              ),
            ),
        ],
      );
    });
  }
}

class _ThemeOption extends StatefulWidget {
  const _ThemeOption({
    required this.number,
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final int number;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_ThemeOption> createState() => _ThemeOptionState();
}

class _ThemeOptionState extends State<_ThemeOption> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final sel = widget.selected;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Pressable(
        onTap: widget.onTap,
        pressedScale: 0.985,
        child: AnimatedContainer(
          duration: EmsMotion.slow,
          curve: EmsMotion.settle,
          transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: sel ? EmsColors.brandSoft : EmsColors.surfaceSunk,
            borderRadius: BorderRadius.circular(EmsRadius.xl),
            border: Border.all(
              color: sel
                  ? EmsColors.brand
                  : (_hover ? EmsColors.lineStrong : EmsColors.line),
              width: sel ? 2 : 1,
            ),
            boxShadow: _hover || sel ? EmsShadows.lifted : const [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(EmsRadius.lg),
                child: AspectRatio(
                  aspectRatio: 1100 / 560,
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: EmsColors.canvas,
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: SizedBox(
                          width: 1100,
                          height: 560,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: widget.child,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 12, 6, 4),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: EmsMotion.base,
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: sel ? EmsColors.brand : EmsColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: sel ? EmsColors.brand : EmsColors.line),
                      ),
                      child: AnimatedSwitcher(
                        duration: EmsMotion.base,
                        switchInCurve: EmsMotion.pop,
                        transitionBuilder: (c, a) =>
                            ScaleTransition(scale: a, child: c),
                        child: sel
                            ? const Icon(Icons.check_rounded,
                                key: ValueKey('on'),
                                size: 17,
                                color: Colors.white)
                            : Text('${widget.number}',
                                key: const ValueKey('off'),
                                style: const TextStyle(
                                    fontFamily: 'CAIRO',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    color: EmsColors.inkSoft)),
                      ),
                    ),
                    const Spacer(),
                    AnimatedOpacity(
                      opacity: _hover && !sel ? 1 : 0,
                      duration: EmsMotion.base,
                      child: const Icon(Icons.arrow_forward_rounded,
                          size: 18, color: EmsColors.brandDeep),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The four totals, as they look in [theme].
class _InfoPreview extends StatelessWidget {
  const _InfoPreview({required this.theme});
  final int theme;

  @override
  Widget build(BuildContext context) {
    Widget card(MyTotInfo info) => switch (theme) {
          2 => MyInfoCard02(cardInfo: info),
          3 => MyInfoCard03(cardInfo: info),
          _ => MyInfoCard01(cardInfo: info),
        };
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Row(
            children: [
              for (var i = 0; i < demoMyData.length; i++) ...[
                if (i > 0) const SizedBox(width: 16),
                Expanded(child: card(demoMyData[i] as MyTotInfo)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Expanded(child: _SkeletonPanel()),
      ],
    );
  }
}

/// The three meter gauges, as they look in [theme].
class _MetersPreview extends StatelessWidget {
  const _MetersPreview({required this.theme, this.dim = false});
  final int theme;
  final bool dim;

  @override
  Widget build(BuildContext context) {
    const sample = [(1, 61250.0, 86400.0), (2, 1680.0, 3240.0), (3, 1820.0, 2000.0)];
    return Opacity(
      opacity: dim ? .55 : 1,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: EmsColors.surface,
          borderRadius: EmsRadius.card,
          border: Border.all(color: EmsColors.line),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < sample.length; i++) ...[
              if (i > 0) const SizedBox(width: 16),
              Expanded(
                child: Chart(
                  meterType: sample[i].$1,
                  consumption: sample[i].$2,
                  maxConsumption: sample[i].$3,
                  numOfTheme: theme,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A quiet stand-in for the rest of the dashboard under the totals.
class _SkeletonPanel extends StatelessWidget {
  const _SkeletonPanel();

  @override
  Widget build(BuildContext context) {
    Widget bar(double w, {double h = 14}) => Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: EmsColors.line,
            borderRadius: BorderRadius.circular(h),
          ),
        );
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: EmsColors.surface,
        borderRadius: EmsRadius.card,
        border: Border.all(color: EmsColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          bar(180, h: 18),
          const SizedBox(height: 28),
          Expanded(
            child: Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: EmsColors.line, width: 22),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        bar(120),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
