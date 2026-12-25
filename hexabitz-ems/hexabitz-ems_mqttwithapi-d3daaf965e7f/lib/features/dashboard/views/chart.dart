import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/indicator.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

//1
class Chart extends StatefulWidget {
  const Chart(
      {Key? key,
      required this.consumption,
      required this.maxConsumption,
      required this.meterType,
      required this.numOfTheme})
      : super(key: key);

  final double consumption;
  final double maxConsumption;
  final int meterType;
  final int numOfTheme;

  @override
  State<Chart> createState() => _ChartState();
}

class _ChartState extends State<Chart> {
  int touchedIndex = -1;
  double consumptionPercent = 0;
  double remainingPercent = 0;
  double remaining = 0;
  String unit = '';
  double limit = 0;

  @override
  void initState() {
    super.initState();
    consumptionPercent = (100 * widget.consumption) / widget.maxConsumption;
    remainingPercent = 100 - consumptionPercent;
    remaining = widget.maxConsumption - widget.consumption;
    limit = widget.maxConsumption / 3.0;
    if (remainingPercent < 0) {
      remainingPercent = 0;
    }
    if (remaining < 0) {
      remaining = 0;
    }
    if (widget.meterType == 1) {
      unit = StringsManager.kWH.tr();
    } else if (widget.meterType == 2 || widget.meterType == 3) {
      unit = '${StringsManager.m_2.tr()}\u{b3}';
    }
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    switch (widget.numOfTheme) {
      case 1:
        return _setTheme01();
      case 2:
        return _setTheme02();
    }
    return const SizedBox();
  }

  Widget _setTheme01() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 200,
          width: 200,
          child: Stack(
            children: [
              PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                      touchCallback: (FlTouchEvent event, pieTouchResponse) {
                    setState(() {
                      if (!event.isInterestedForInteractions ||
                          pieTouchResponse == null ||
                          pieTouchResponse.touchedSection == null) {
                        touchedIndex = -1;
                        return;
                      }
                      touchedIndex =
                          pieTouchResponse.touchedSection!.touchedSectionIndex;
                    });
                  }),
                  sectionsSpace: 2,
                  centerSpaceRadius: 70,
                  startDegreeOffset: 180,
                  sections: showingSections(),
                ),
              ),
              SizedBox(
                  width: 200,
                  child: Center(
                    child: Text(
                      widget.meterType == 1
                          ? StringsManager.electricity.tr()
                          : widget.meterType == 2
                              ? StringsManager.water.tr()
                              : StringsManager.gas.tr(),
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          width: 230,
          child: Indicator(
            color: remaining == 0
                ? const Color(0xfff44336)
                : const Color(0xff4CAF50),
            text: '${StringsManager.consumption_with_two_dots.tr()} ${widget.consumption.toStringAsFixed(2)} $unit',
            isSquare: true,
            size: 16,
          ),
        ),
        const SizedBox(
          height: 4,
        ),
        SizedBox(
          width: 230,
          child: Indicator(
            color: const Color(0xff9E9E9E),
            text: '${StringsManager.remaining_with_two_dots.tr()} ${remaining.toStringAsFixed(2)} $unit',
            isSquare: true,
            size: 16,
          ),
        ),
        const SizedBox(
          height: 4,
        ),
      ],
    );
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(2, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 19.0 : 12.0;
      final radius = isTouched ? 50.0 : 40.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: remaining == 0
                ? const Color(0xfff44336)
                : const Color(0xff4CAF50),
            value: widget.consumption,
            title: '${consumptionPercent.toStringAsFixed(1)}%',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            color: const Color(0xff9E9E9E),
            value: remaining,
            title: '${remainingPercent.toStringAsFixed(1)}%',
            showTitle: remainingPercent > 0,
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        default:
          throw Error();
      }
    });
  }

  Widget _setTheme02() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
              height: 230,
              width: 230,
              child: Stack(
                children: [
                  SfRadialGauge(
                    axes: <RadialAxis>[
                      RadialAxis(
                        minimum: 0,
                        maximum: widget.maxConsumption,
                        axisLabelStyle: const GaugeTextStyle(
                          fontWeight: FontWeight.w800,
                          color: Colors.black54,
                        ),
                        canRotateLabels: true,
                        maximumLabels: 2,
                        radiusFactor: 1,
                        axisLineStyle: const AxisLineStyle(
                          cornerStyle: CornerStyle.bothCurve,
                          color: Colors.black54,
                          thickness: 8,
                        ),
                        annotations: <GaugeAnnotation>[
                          GaugeAnnotation(
                            angle: 90,
                            positionFactor: 0.0,
                            widget: Text(
                              widget.meterType == 1
                                  ? StringsManager.electricity.tr()
                                  : widget.meterType == 2
                                      ? StringsManager.water.tr()
                                      : StringsManager.gas.tr(),
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                          GaugeAnnotation(
                            angle: 90,
                            positionFactor: 0.5,
                            widget: Text(
                              "${consumptionPercent.toInt().toString()} %",
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                        ranges: _getRanges(),
                      ),
                    ],
                  ),
                ],
              )),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            width: 230,
            child: Indicator(
              size: 16,
              color: remaining == 0
                  ? const Color(0xfff44336)
                  : const Color(0xff4CAF50),
              text:
                  '${StringsManager.consumption_with_two_dots.tr()} ${widget.consumption.toStringAsFixed(2)} $unit',
              isSquare: true,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          SizedBox(
            width: 230,
            child: Indicator(
              size: 16,
              color: const Color(0xff9E9E9E),
              text: '${StringsManager.remaining_with_two_dots.tr()} ${remaining.toStringAsFixed(2)}$unit',
              isSquare: true,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
        ],
      ),
    );
  }

  List<GaugeRange> _getRanges() {
    if (consumptionPercent > 66) {
      return [
        GaugeRange(
            startValue: 0,
            endValue: limit,
            color: AppColors.whatsAppGreen,
            startWidth: 16,
            endWidth: 16),
        GaugeRange(
            startValue: limit,
            endValue: limit * 2,
            color: AppColors.buildingsColor,
            startWidth: 16,
            endWidth: 16),
        GaugeRange(
            startValue: limit * 2,
            endValue: widget.consumption,
            color: AppColors.saleRed,
            startWidth: 16,
            endWidth: 16),
      ];
    } else if (consumptionPercent > 34) {
      return [
        GaugeRange(
            startValue: 0,
            endValue: limit,
            color: AppColors.whatsAppGreen,
            startWidth: 16,
            endWidth: 16),
        GaugeRange(
            startValue: limit,
            endValue: widget.consumption,
            color: AppColors.buildingsColor,
            startWidth: 16,
            endWidth: 16),
      ];
    } else {
      return [
        GaugeRange(
            startValue: 0,
            endValue: widget.consumption,
            color: AppColors.whatsAppGreen,
            startWidth: 16,
            endWidth: 16),
      ];
    }
  }
}
