import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/features/meter/bloc/meter_type_bloc/meter_type_bloc.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/shared_widgets/charts/analysis_column_chart.dart';
import '../../../../core/shared_widgets/charts/column_chart.dart';
import '../../../../core/strings_manager/strings_manager.dart';
import '../../../../core/utilities/classes.dart';
import '../../../analysis/models/multiple_meter_report_model.dart';
import '../../models/controller.dart';
import '../../models/report_chart_model.dart';
import '../../models/report_model.dart';

class CurrentPDFScreen extends StatefulWidget {
  const CurrentPDFScreen({Key? key}) : super(key: key);

  @override
  State<CurrentPDFScreen> createState() => _CurrentPDFScreenState();
}

class _CurrentPDFScreenState extends State<CurrentPDFScreen> {
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.current_pdf.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      bottomSheet: const CreditFooter(),
      body: BlocProvider(
        create: (context) => MeterTypeBloc()..add(FetchMeterTypeData()),
        child: Builder(
            builder: (context) => BlocBuilder(
                bloc: BlocProvider.of<MeterTypeBloc>(context),
                builder: (context, state) {
                  if (state is MeterTypeLoading) {
                    return const LoadingScreen();
                  } else if (state is MeterTypeLoaded) {
                    if (state.rebuildNUmber == 1) {
                      BlocProvider.of<MeterTypeBloc>(context)
                          .add(FetchMeterTypeData());
                      return const SizedBox();
                    }
                    return CurrentPDFView(
                      meterTypes: state.meterTypes!,
                    );
                  } else if (state is MeterTypeLoadError) {
                    return SimpleErrorWidget(
                      type: state.error.errorType,
                      body: state.error.msg,
                      canClose: false,
                      tryAgainFunction: () {
                        BlocProvider.of<MeterTypeBloc>(context)
                            .add(FetchMeterTypeData());
                      },
                    );
                  }
                  return const SizedBox();
                })),
      ),
    );
  }
}

class CurrentPDFView extends StatefulWidget {
  const CurrentPDFView({Key? key, required this.meterTypes}) : super(key: key);
  final MeterTypesModel meterTypes;
  @override
  State<CurrentPDFView> createState() => _CurrentPDFViewState();
}

class _CurrentPDFViewState extends State<CurrentPDFView> {
  List<ReportChartModel> reportChartModel = [];
  final CurrentPDFController myController = CurrentPDFController();

  @override
  void initState() {
    _getDummyData();
    super.initState();
  }

  void _getDummyData() {
    for (int i = 0; i < 5; i++) {
      for (int j = 0; j < 3; j++) {
        reportChartModel.add(ReportChartModel(
            name: 'Graph $i type $j',
            date: "test",
            parameterId: 1,
            tagIds: [0, 1],
            meterIds: [0],
            benchmark: _getRandomDouble(25, 65),
            barTitles: j == 0
                ? [
                    'Meter 1',
                    'Meter 2',
                    'Meter 3',
                    'Meter 4',
                  ]
                : [
                    'Tag 1',
                    'Tag 2',
                    'Tag 3',
                    'Tag 4',
                  ],
            type: j,
            graph: j == 0 ? _getDummyGraph1() : _getDummyGraph2()));
      }
    }
  }

  List<GraphBar> _getDummyDetails() {
    List<GraphBar> graphBar = [];
    for (int i = 0; i < 50; i++) {
      graphBar.add(GraphBar(
        date: '$i',
        value: _getRandomDouble(0, 100),
      ));
    }
    return graphBar;
  }

  List<Graph> _getDummyGraph1() {
    List<Graph> graph = [];
    for (int i = 0; i < 4; i++) {
      graph.add(Graph(
          unit: "unit $i", graphName: "Name $i", details: _getDummyDetails()));
    }
    return graph;
  }

  List<Graph> _getDummyGraph2() {
    List<Graph> graph = [];
    graph.add(
        Graph(unit: "unit ", graphName: "Name ", details: _getDummyDetails()));
    return graph;
  }

  double _getRandomDouble(int min, int max) {
    final Random random = Random();
    return min + random.nextDouble() * (max - min);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30, top: 10, left: 10, right: 10),
      child: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.all(20),
            itemBuilder: (ctx, index) {
              if (reportChartModel[index].graph!.length > 1) {
                List<MultiDateModel> multiDateModel =
                    _getMultiDateModels(reportChartModel[index].graph!);

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: AnalysisColumnSpacing(
                    controller: myController,
                    title: reportChartModel[index].graph![0].graphName!,
                    data: multiDateModel,
                    columnSeriesTitle: reportChartModel[index].barTitles!,
                    // xAxisTitle: state.multiDateConsumptionModel!.graph!.unit!,
                    benchmark: reportChartModel[index].benchmark ?? 0.0,
                  ),
                );
              } else {
                Map<String, double> graph = <String, double>{};
                graph = Map.fromIterables(
                    reportChartModel[index]
                        .graph![0]
                        .details!
                        .map((e) => e.date!),
                    reportChartModel[index]
                        .graph![0]
                        .details!
                        .map((e) => e.value!));
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ColumnChart(
                    title: reportChartModel[index].graph![0].graphName!,
                    data: graph,
                    xAxisTitle: reportChartModel[index].graph![0].unit ?? "",
                    benchmark: reportChartModel[index].benchmark ?? 0.0,
                  ),
                );
              }
            },
            itemCount: reportChartModel.length,
          ),
          Align(
            alignment: const Alignment(1, 0.9),
            child: FloatingActionButton.extended(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                    // side: BorderSide(width: 3, color: Colors.deepOrangeAccent),
                    borderRadius: BorderRadius.circular(10)),
                elevation: 5,
                onPressed: () {
                  myController.addToReport();
                },
                extendedTextStyle: const TextStyle(fontSize: 14),
                label: const Text("Open as pdf")),
          ),
        ],
      ),
    );
  }

  List<MultiDateModel> _getMultiDateModels(List<Graph> list) {
    List<MultiDateModel> multiDateModel = [];
    for (Graph x in list) {
      multiDateModel.add(MultiDateModel(graph: x));
    }
    return multiDateModel;
  }
}
