import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_buttons.dart';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/shared_widgets/simple_custom_loading.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/reporting/blocs/report_bloc/report_bloc.dart';
import 'package:ems/features/reporting/models/report_model.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image/image.dart' as img;

// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';

import '../../ui_helpers/platform.dart';
// ignore: avoid_classes_with_only_static_members
///To save the pdf file in the device

class ColumnChart extends StatefulWidget {
  final Map<String, double> data; //make it a class
  final String xAxisTitle;
  final String title;
  final double benchmark;
  const ColumnChart(
      {Key? key,
      required this.data,
      required this.xAxisTitle,
      this.title = '',
      this.benchmark = 0})
      : super(key: key);

  @override
  State<ColumnChart> createState() => _ColumnChartState();
}

class _ColumnChartState extends State<ColumnChart> {
  /// Room above the tallest bar or the benchmark, whichever is higher, so
  /// the benchmark line and its label are never cut off.
  double? _axisMax() {
    var top = widget.benchmark.toDouble();
    for (final v in widget.data.values) {
      if (v > top) top = v;
    }
    return top <= 0 ? null : top * 1.15;
  }
  late List<_ChartData> data = [];
  late TooltipBehavior _tooltip;

  late ZoomPanBehavior _zoomingPanBehavior;
  late GlobalKey<SfCartesianChartState> _cartesianChartKey;
  bool isAddedToReport = false;

  @override
  void dispose() {
    SmartDialog.dismiss();
    super.dispose();
  }

  @override
  void initState() {
    _cartesianChartKey = GlobalKey();
    _zoomingPanBehavior = ZoomPanBehavior(
        enablePanning: true,
        enableDoubleTapZooming: true,
        enablePinching: true,

        /// To enable the selection zooming here.
        enableSelectionZooming: true);
    widget.data.forEach((key, value) {
      data.add(_ChartData(key, value));
    });
    // data = [
    //   _ChartData('CHN', 12),
    //   _ChartData('GER', 15),
    //   _ChartData('RUS', 30),
    //   _ChartData('BRZ', 6.4),
    //   _ChartData('IND', 14)
    // ];
    _tooltip = TooltipBehavior(
      enable: true,
    );
    super.initState();
  }

/*  Future<void> _renderPDF() async {
    final List<int> imageBytes = await _readImageData();
    final PdfBitmap bitmap = PdfBitmap(imageBytes);
    final PdfDocument document = PdfDocument();
    document.pageSettings.size =
        Size(bitmap.width.toDouble(), bitmap.height.toDouble());
    final PdfPage page = document.pages.add();
    final Size pageSize = page.getClientSize();
    page.graphics.drawImage(bitmap, Rect.fromLTWH(0, 0, pageSize.width, 400));
    await FileSaveHelper.saveAndLaunchFile(
        await document.save(), 'cartesian_chart.pdf');
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5))),
      duration: Duration(milliseconds: 2000),
      content: Text('Chart has been exported as PDF document.'),
    ));
  }*/

  Future<List<int>> _readImageData() async {
    final ui.Image? data = await _cartesianChartKey.currentState!
        .toImage(pixelRatio: CurrentPlatform.isMobile() ? 2 : 1);
    final ByteData? bytes =
        await data!.toByteData(format: ui.ImageByteFormat.png);
    //_pngToJpg(bytes!.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes));
    return bytes!.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
/*    return _pngToJpg(
        bytes!.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes));*/
  }

  Future<List<int>> _pngToJpg(Uint8List pngBytes) async {
    final pngImage = img.decodePng(pngBytes);
    final pngImageResized = img.copyResize(pngImage!, width: 1800, height: 400);
    return img.encodePng(pngImageResized);
  }

  Widget _reportButton() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      ElevatedButton(
        onPressed: () async {
          if (isAddedToReport) {
          } else {}
          final reporting = Provider.of<Reporting>(context, listen: false);
          final List<int> imageBytes = await _readImageData();
          reporting.addChart(MapEntry(widget.title, imageBytes), context);
        },
        child: AutoSizeText(
          StringsManager.add_to_report.tr(),
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.white,
              // fontWeight: FontWeight.bold,
              fontSize: 14),
        ),
      ),
      const SizedBox(
        width: 10,
      ),
      Consumer<Reporting>(builder: (ctx, reporting, child) {
        return ElevatedButton(
          style: EmsButtons.solid(EmsColors.brandDeep),
          onPressed: () async {
            SmartDialog.showLoading(
              animationType: SmartAnimationType.scale,
              builder: (_) => const CustomLoading(type: 1),
            );
            if (CurrentPlatform.isMobile() || kIsWeb) {
              Navigator.of(context)
                  .pushReplacementNamed(AppRoutes.Current_Report_PAGE);
            } else {
              await reporting.generate();
              SmartDialog.dismiss();
            }
            //PdfApi.openFile(pdfFile);
            // reporting.documentDocument();
            //  _renderPDF();
          },
          child: Text(
            StringsManager.view_report.tr(),
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.white,
                // fontWeight: FontWeight.bold,
                fontSize: 14),
          ),
        );
      }),
      const SizedBox(
        width: 10,
      ),
      ElevatedButton(
        style: EmsButtons.solid(EmsColors.warning),
        onPressed: () async {
          /*if (isAddedToReport) {
              } else {}*/
          final reporting = Provider.of<Reporting>(context, listen: false);
          ReportFileModel report = await reporting.savePDF(context);
          BlocProvider.of<ReportBloc>(context, listen: false)
              .add(SetReportData(reportFileModel: report));
        },
        child: Text(
          StringsManager.save_report.tr(),
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.white,
              // fontWeight: FontWeight.bold,
              fontSize: 14),
        ),
      ),
    ]);
  }

  Widget _zoomButton() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 7 * 50),
      padding: EdgeInsets.zero,
      decoration: const BoxDecoration(
        border: Border(
          /*   left: BorderSide(color: Colors.red, width: 3),
                right: BorderSide(color: Colors.red, width: 3),
                top: BorderSide(color: Colors.red, width: 3),*/
          bottom: BorderSide(color: AppColors.primaryColor, width: 3),
        ),
      ),
      height: 30,
      width: 7 * 50,
      child: InkWell(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: <
              Widget>[
        SizedBox(
          width: 50,
          //  padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.zoom_in.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.add, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.zoomIn();
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          //padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.zoom_out.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.remove,
                color: Colors.black,
              ),
              onPressed: () async {
                print(DateFormat('yyyy-MM-dd-kk-mm-ss').format(DateTime.now()));
                _zoomingPanBehavior.zoomOut();
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          //padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.pan_up.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.keyboard_arrow_up, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.panToDirection('top');
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          // padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.pan_down.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.panToDirection('bottom');
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          //  padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.pan_left.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.panToDirection('left');
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          // padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.pan_right.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.keyboard_arrow_right, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.panToDirection('right');
              },
            ),
          ),
        ),
        SizedBox(
          width: 50,
          // padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
          child: Tooltip(
            message: StringsManager.reset.tr(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.refresh, color: Colors.black),
              onPressed: () {
                _zoomingPanBehavior.reset();
              },
            ),
          ),
        ),
      ])),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.start, children: [
      _buildSpacingColumnChart(),
      Responsive.isMobile(context)
          ? Column(
              children: [
                _zoomButton(),
                const SizedBox(
                  height: 10,
                ),
                //if (!kIsWeb)
                _reportButton(),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  width: 15,
                ),
                //if (!kIsWeb)
                _reportButton(),
                const Expanded(
                  flex: 2,
                  child: SizedBox(
                    width: 10,
                  ),
                ),
                _zoomButton(),
                const Expanded(
                  flex: 4,
                  child: SizedBox(
                    width: 10,
                  ),
                ),
              ],
            ),
    ]);
  }

  double _getRandomDouble(int min, int max) {
    final Random random = Random();
    return min + random.nextDouble() * (max - min);
  }

  SfCartesianChart _buildSpacingColumnChart() {
    return SfCartesianChart(
        key: _cartesianChartKey,
        title: ChartTitle(
            text: widget.title,
            textStyle: TextStyle(
                color: AppColors.appBarColor,
                fontSize: Responsive.isMobile(context)
                    ? 12
                    : Responsive.isTablet(context)
                        ? 14
                        : 18,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.bold)),
        zoomPanBehavior: _zoomingPanBehavior,
        primaryXAxis: CategoryAxis(
            labelRotation: 0,
/*            title: AxisTitle(
                text: widget.title,
                textStyle: TextStyle(
                    color: AppColors.appBarColor,
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold)),*/
/*            zoomFactor: ((10 / data.length)),
            zoomPosition: 0.0,
            visibleMaximum: 10,
            visibleMinimum: 10,*/
            //name: "",
            maximumLabels: 1),
        primaryYAxis: NumericAxis(
            maximum: _axisMax(),
            plotBands: <PlotBand>[
              PlotBand(
                  verticalTextPadding: '1%',
                  horizontalTextPadding: '1%',
                  shouldRenderAboveSeries: true,
                  text: StringsManager.benchmark.tr(),
                  horizontalTextAlignment: TextAnchor.start,
                  textAngle: 0,
                  verticalTextAlignment: TextAnchor.start,
                  start: widget.benchmark,
                  end: widget.benchmark,
                  textStyle: const TextStyle(
                      fontFamily: 'CAIRO',
                      color: EmsColors.danger,
                      fontSize: 12,
                      fontWeight: FontWeight.w700),
                  borderColor: EmsColors.danger,
                  dashArray: const <double>[6, 4],
                  borderWidth: 1.6)
            ],
            minimum: 0,
            // interval: 5,
            // borderColor: Colors.red,
            edgeLabelPlacement: EdgeLabelPlacement.shift,
            enableAutoIntervalOnZooming: true,
            title: AxisTitle(
                text: '${StringsManager.consumption.tr()}(${widget.xAxisTitle})',
                textStyle: const TextStyle(fontWeight: FontWeight.w600)),
            labelAlignment: LabelAlignment.start,
            //zoomFactor: 2,
            decimalPlaces: 2),
        tooltipBehavior: _tooltip,
        series: <CartesianSeries<_ChartData, String>>[
          ColumnSeries<_ChartData, String>(
              dataSource: data,
              onCreateShader: (ShaderDetails details) {
                return ui.Gradient.linear(details.rect.topCenter,
                    details.rect.bottomCenter, const <Color>[
                  Colors.indigo,
                  Colors.blue,
                  Colors.lightBlueAccent
                ], <double>[
                  0.3,
                  0.6,
                  0.9
                ]);
              },
              xValueMapper: (_ChartData data, _) => data.x,
              yValueMapper: (_ChartData data, _) => data.y,
              name: StringsManager.consumption.tr(),
              color: const Color.fromRGBO(8, 142, 255, 1))
        ]);
  }
}

class _ChartData {
  _ChartData(this.x, this.y);

  final String x;
  final double y;
}

/*class FileSaveHelper {
  static const MethodChannel _platformCall = MethodChannel('launchFile');

  ///To save the pdf file in the device
  static Future<void> saveAndLaunchFile(
      List<int> bytes, String fileName) async {
    String? path;
    if (Platform.isAndroid ||
        Platform.isIOS ||
        Platform.isLinux ||
        Platform.isWindows) {
      final Directory directory = await getApplicationSupportDirectory();
      path = directory.path;
      print('path');
      print(path);
    } else {
      path = await PathProviderPlatform.instance.getApplicationSupportPath();
    }
    final File file =
        File(Platform.isWindows ? '$path\\$fileName' : '$path/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    if (Platform.isAndroid || Platform.isIOS) {
      final Map<String, String> argument = <String, String>{
        'file_path': '$path/$fileName'
      };
      try {
        //ignore: unused_local_variable
        final Future<Map<String, String>?> result =
            _platformCall.invokeMethod('viewPdf', argument);
      } catch (e) {
        throw Exception(e);
      }
    } else if (Platform.isWindows) {
      await Process.run('start', <String>['$path\\$fileName'],
          runInShell: true);
    } else if (Platform.isMacOS) {
      await Process.run('open', <String>['$path/$fileName'], runInShell: true);
    } else if (Platform.isLinux) {
      await Process.run('xdg-open', <String>['$path/$fileName'],
          runInShell: true);
    }
  }
}*/
