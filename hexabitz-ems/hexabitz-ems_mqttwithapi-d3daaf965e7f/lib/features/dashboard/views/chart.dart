import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/ui_helpers/indicator.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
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

  Color get _accent => widget.meterType == 1
      ? EmsColors.electricity
      : widget.meterType == 2
          ? EmsColors.water
          : EmsColors.gas;

  String get _name => widget.meterType == 1
      ? StringsManager.electricity.tr()
      : widget.meterType == 2
          ? StringsManager.water.tr()
          : StringsManager.gas.tr();

  /// Used part: the meter colour, red once the benchmark is reached.
  Color get _usedColor => remaining == 0 ? EmsColors.danger : _accent;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    Widget chart;
    switch (widget.numOfTheme) {
      case 1:
        chart = _setTheme01();
        break;
      case 2:
        chart = _setTheme02();
        break;
      default:
        return const SizedBox();
    }
    return _ChartTile(
      accent: _accent,
      title: _name,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          chart,
          const SizedBox(height: 16),
          Indicator(
            color: _usedColor,
            text:
                '${StringsManager.consumption_with_two_dots.tr()} ${widget.consumption.toStringAsFixed(2)} $unit',
            isSquare: false,
            size: 10,
          ),
          const SizedBox(height: 6),
          Indicator(
            color: EmsColors.lineStrong,
            text:
                '${StringsManager.remaining_with_two_dots.tr()} ${remaining.toStringAsFixed(2)} $unit',
            isSquare: false,
            size: 10,
          ),
        ],
      ),
    );
  }

  Widget _setTheme01() {
    return SizedBox(
      height: 200,
      width: 200,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 1400),
        curve: EmsMotion.settle,
        builder: (context, t, _) => Stack(
          alignment: Alignment.center,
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
                sectionsSpace: 3,
                centerSpaceRadius: 66,
                startDegreeOffset: 270,
                sections: showingSections(t),
              ),
              duration: const Duration(milliseconds: 260),
              curve: EmsMotion.settle,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${(consumptionPercent * t).toStringAsFixed(1)}%',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 24, color: EmsColors.ink),
                ),
                Text(_name, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections([double t = 1]) {
    final used = widget.consumption * t;
    final rest = remaining + widget.consumption * (1 - t);
    return List.generate(2, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 15.0 : 11.0;
      final radius = isTouched ? 30.0 : 24.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: _usedColor,
            value: used <= 0 ? 0.0001 : used,
            title: isTouched ? '${consumptionPercent.toStringAsFixed(1)}%' : '',
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            color: EmsColors.line,
            value: rest <= 0 ? 0.0001 : rest,
            title: isTouched ? '${remainingPercent.toStringAsFixed(1)}%' : '',
            showTitle: remainingPercent > 0,
            radius: radius,
            titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: EmsColors.inkSoft),
          );
        default:
          throw Error();
      }
    });
  }

  Widget _setTheme02() {
    return SizedBox(
      height: 220,
      width: 220,
      child: SfRadialGauge(
        enableLoadingAnimation: true,
        animationDuration: 1400,
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: widget.maxConsumption,
            axisLabelStyle: const GaugeTextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 11,
              color: EmsColors.muted,
            ),
            canRotateLabels: true,
            maximumLabels: 2,
            radiusFactor: 1,
            showTicks: false,
            axisLineStyle: const AxisLineStyle(
              cornerStyle: CornerStyle.bothCurve,
              color: EmsColors.line,
              thickness: 14,
            ),
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                angle: 90,
                positionFactor: 0.0,
                widget: Text(
                  _name,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              GaugeAnnotation(
                angle: 90,
                positionFactor: 0.42,
                widget: EmsCountUp(
                  value: consumptionPercent.isFinite ? consumptionPercent.toInt() : 0,
                  suffix: ' %',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 22),
                ),
              ),
            ],
            ranges: _getRanges(),
          ),
        ],
      ),
    );
  }

  List<GaugeRange> _getRanges() {
    GaugeRange r(double a, double b, Color c) => GaugeRange(
        startValue: a,
        endValue: b,
        color: c,
        startWidth: 14,
        endWidth: 14);
    if (consumptionPercent > 66) {
      return [
        r(0, limit, EmsColors.success),
        r(limit, limit * 2, EmsColors.warning),
        r(limit * 2, widget.consumption, EmsColors.danger),
      ];
    } else if (consumptionPercent > 34) {
      return [
        r(0, limit, EmsColors.success),
        r(limit, widget.consumption, EmsColors.warning),
      ];
    } else {
      return [
        r(0, widget.consumption, EmsColors.success),
      ];
    }
  }
}

class _ChartTile extends StatelessWidget {
  const _ChartTile({required this.accent, required this.title, required this.child});
  final Color accent;
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
      decoration: BoxDecoration(
        color: EmsColors.surfaceSunk,
        borderRadius: BorderRadius.circular(EmsRadius.md),
        border: Border.all(color: EmsColors.line),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
