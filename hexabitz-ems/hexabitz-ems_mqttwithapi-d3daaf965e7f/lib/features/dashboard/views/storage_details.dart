import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/dashboard/models/admin_dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 5,
      color: const Color(0xFFF5F5F5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            width: 1.5,
            // assign the color to the border color
            color: AppColors.accentColor,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              StringsManager.meter_details.tr(),
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16.h),
            Consumer<ThemeChart>(builder: (context, themeChart, child) {
              return SafeArea(
                child: SizedBox(
                  height: ((themeChart.formThemes == "Horizontal") &&
                          !Responsive.isMobile(context))
                      ? null
                      : 1200,
                  width: (MediaQuery.of(context).size.width),
                  child: ((themeChart.formThemes == "Horizontal") &&
                          !Responsive.isMobile(context))
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: _chooseTheme(themeChart.usersThemes),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          // direction: (themeChart.formThemes == "Horizontal")
                          //     ? Axis.horizontal
                          //     : Axis.vertical,
                          //: Axis.horizontal,
                          children: _chooseTheme(themeChart.usersThemes),
                        ),
                ),
              );
            }),
          ],
        ),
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
