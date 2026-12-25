import 'package:ems/features/dashboard/models/user_dashboard_model.dart';
import 'package:material_ui/material_ui.dart';

import 'package:syncfusion_flutter_charts/charts.dart';

class DashboardColumnSpacing extends StatefulWidget {
  /// Creates the column chart with columns width and space change option
  const DashboardColumnSpacing({Key? key}) : super(key: key);

  @override
  _DashboardColumnSpacingState createState() => _DashboardColumnSpacingState();
}

class _DashboardColumnSpacingState extends State<DashboardColumnSpacing> {
  late final UserDashboard? userDashboard;
  late double _columnWidth;
  late double _columnSpacing;
  List<ChartSampleData>? chartData;
  TooltipBehavior? _tooltipBehavior;

  @override
  void initState() {
    _columnWidth = 0.8;
    _columnSpacing = 0.2;
    _tooltipBehavior = TooltipBehavior(enable: true);
    chartData = <ChartSampleData>[
      ChartSampleData(
          x: '1', y: 16, secondSeriesYValue: 8, thirdSeriesYValue: 13),
      ChartSampleData(
          x: '3', y: 8, secondSeriesYValue: 10, thirdSeriesYValue: 7),
      ChartSampleData(
          x: '4', y: 12, secondSeriesYValue: 10, thirdSeriesYValue: 5),
      ChartSampleData(
          x: '6', y: 4, secondSeriesYValue: 8, thirdSeriesYValue: 14),
      ChartSampleData(
          x: '7', y: 8, secondSeriesYValue: 5, thirdSeriesYValue: 4),
      ChartSampleData(
          x: '8', y: 16, secondSeriesYValue: 8, thirdSeriesYValue: 13),
      ChartSampleData(
          x: '10', y: 8, secondSeriesYValue: 3, thirdSeriesYValue: 7),
      ChartSampleData(
          x: '12', y: 12, secondSeriesYValue: 10, thirdSeriesYValue: 5),
      ChartSampleData(
          x: '13', y: 4, secondSeriesYValue: 8, thirdSeriesYValue: 14),
      ChartSampleData(
          x: '15', y: 8, secondSeriesYValue: 5, thirdSeriesYValue: 4),
      ChartSampleData(
          x: '17', y: 16, secondSeriesYValue: 5, thirdSeriesYValue: 13),
      ChartSampleData(
          x: '20', y: 8, secondSeriesYValue: 4, thirdSeriesYValue: 7),
      ChartSampleData(
          x: '21', y: 12, secondSeriesYValue: 10, thirdSeriesYValue: 5),
      ChartSampleData(
          x: '22', y: 4, secondSeriesYValue: 9, thirdSeriesYValue: 14),
      ChartSampleData(
          x: '23', y: 8, secondSeriesYValue: 9, thirdSeriesYValue: 4),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildSpacingColumnChart();
  }

  ///Get the cartesian chart widget
  SfCartesianChart _buildSpacingColumnChart() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      title: ChartTitle(text: 'Meters Consumption in the last 24 hours'),
      primaryXAxis: CategoryAxis(
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
          maximum: 20,
          minimum: 0,
          interval: 4,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0)),
      series: _getDefaultColumn(),
      legend: Legend(isVisible: true),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  ///Get the column series
  List<ColumnSeries<ChartSampleData, String>> _getDefaultColumn() {
    return <ColumnSeries<ChartSampleData, String>>[
      ColumnSeries<ChartSampleData, String>(

          /// To apply the column width here.
          width: _columnWidth,

          /// To apply the spacing betweeen to two columns here.
          spacing: _columnSpacing,
          dataSource: chartData!,
          color: const Color(0xff1ac27b),
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.y,
          name: 'Electricity'),
      ColumnSeries<ChartSampleData, String>(
          dataSource: chartData!,
          width: _columnWidth,
          spacing: _columnSpacing,
          color: const Color(0xff18c4ee),
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.secondSeriesYValue,
          name: 'Water'),
      ColumnSeries<ChartSampleData, String>(
          dataSource: chartData!,
          width: _columnWidth,
          spacing: _columnSpacing,
          color: const Color(0xffec604d),
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.thirdSeriesYValue,
          name: 'Gas')
    ];
  }

  @override
  void dispose() {
    chartData!.clear();
    super.dispose();
  }
}

///Chart sample data
class ChartSampleData {
  /// Holds the datapoint values like x, y, etc.,
  ChartSampleData(
      {this.x,
      this.y,
      this.xValue,
      this.yValue,
      this.secondSeriesYValue,
      this.thirdSeriesYValue,
      this.pointColor,
      this.size,
      this.text,
      this.open,
      this.close,
      this.low,
      this.high,
      this.volume});

  /// Holds x value of the datapoint
  final dynamic x;

  /// Holds y value of the datapoint
  final num? y;

  /// Holds x value of the datapoint
  final dynamic xValue;

  /// Holds y value of the datapoint
  final num? yValue;

  /// Holds y value of the datapoint(for 2nd series)
  final num? secondSeriesYValue;

  /// Holds y value of the datapoint(for 3nd series)
  final num? thirdSeriesYValue;

  /// Holds point color of the datapoint
  final Color? pointColor;

  /// Holds size of the datapoint
  final num? size;

  /// Holds datalabel/text value mapper of the datapoint
  final String? text;

  /// Holds open value of the datapoint
  final num? open;

  /// Holds close value of the datapoint
  final num? close;

  /// Holds low value of the datapoint
  final num? low;

  /// Holds high value of the datapoint
  final num? high;

  /// Holds open value of the datapoint
  final num? volume;
}
