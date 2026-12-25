import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/models/admin_dashboard_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'chart.dart';

class StarageDetails extends StatelessWidget {
  final AdminDashboard? adminDashboard;

  StarageDetails({
    Key? key,
    this.adminDashboard,
  }) : super(key: key) {
    daysInMonth = DateTimeRange(
            start: DateTime(DateTime.now().year, DateTime.now().month),
            end: DateTime(DateTime.now().year, DateTime.now().month + 1))
        .duration
        .inDays;
  }
  late final int daysInMonth;
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Container(
      decoration: BoxDecoration(
        color: EmsColors.surface,
        borderRadius: EmsRadius.card,
        border: Border.all(color: EmsColors.line),
        boxShadow: EmsShadows.card,
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            StringsManager.meter_details.tr(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 18),
          Consumer<ThemeChart>(builder: (context, themeChart, child) {
            final row = (themeChart.formThemes == "Horizontal") &&
                !Responsive.isMobile(context);
            final items = _chooseTheme(themeChart.usersThemes);
            return AnimatedSwitcher(
              duration: EmsMotion.base,
              child: KeyedSubtree(
                key: ValueKey('${themeChart.usersThemes}-$row'),
                child: row
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var i = 0; i < items.length; i++) ...[
                            if (i > 0) const SizedBox(width: 16),
                            Expanded(
                              child: EmsEntrance(index: i + 7, child: items[i]),
                            ),
                          ],
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < items.length; i++) ...[
                            if (i > 0) const SizedBox(height: 16),
                            EmsEntrance(index: i + 7, child: items[i]),
                          ],
                        ],
                      ),
              ),
            );
          }),
        ],
      ),
    );
  }

  List<Widget> _chooseTheme(String usersThemes) {
    switch (usersThemes) {
      case "theme1":
        return _setTheme(1);
      case "theme2":
        return _setTheme(2);
      default:
        return [];
    }
  }

  List<Widget> _setTheme(int numOfTheme) {
    List<Widget> metersDetails = [
      Chart(
        consumption: adminDashboard?.electricityConsumptionSum?.toDouble() ?? 0,
        maxConsumption:
            (adminDashboard?.electricityDailyBenchmark?.toDouble() ?? 100) *
                daysInMonth *
                ((adminDashboard?.electricityMeterCount ?? 1) == 0
                    ? 1
                    : (adminDashboard?.electricityMeterCount ?? 1)),
        meterType: 1, //Electricity
        numOfTheme: numOfTheme,
      ),
      Chart(
        consumption: adminDashboard?.waterConsumptionSum?.toDouble() ?? 0,
        maxConsumption:
            (adminDashboard?.waterDailyBenchmark?.toDouble() ?? 100) *
                daysInMonth *
                ((adminDashboard?.waterMeterCount ?? 1) == 0
                    ? 1
                    : (adminDashboard?.waterMeterCount ?? 1)),
        meterType: 2, //water
        numOfTheme: numOfTheme,
      ),
      Chart(
        consumption: adminDashboard?.gasConsumptionSum?.toDouble() ?? 0,
        maxConsumption: (adminDashboard?.gasDailyBenchmark?.toDouble() ?? 100) *
            daysInMonth *
            ((adminDashboard?.gasMetersCount ?? 1) == 0
                ? 1
                : (adminDashboard?.gasMetersCount ?? 1)),
        meterType: 3, //Gas
        numOfTheme: numOfTheme,
      ),
    ];
    return metersDetails;
  }
}
