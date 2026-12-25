import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/charts/analysis_column_chart.dart';
import 'package:ems/core/shared_widgets/charts/column_chart.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loader.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/shared_widgets/simple_data_time_picker.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/shared_widgets/simple_drop_down_multi_option.dart';
import 'package:ems/core/shared_widgets/simple_expandable_panel.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/analysis/blocs/analysis_bloc/analysis_bloc.dart';
import 'package:ems/features/analysis/models/analysis_model.dart';
import 'package:ems/features/analysis/models/multi_date_consumption_model.dart';
import 'package:ems/features/analysis/models/multiple_meter_report_model.dart';
import 'package:ems/features/analysis/models/parameter_report_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings_manager/strings_manager.dart';

class AnalysisPage extends StatelessWidget {
  const AnalysisPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);

    return Scaffold(
      drawer: const SideMenu(),
      bottomSheet: const CreditFooter(),
      appBar: AppBar(
        title: Text(
          StringsManager.analysis.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        backgroundColor: AppColors.appBarColor,
      ),
      body: BlocProvider(
        create: (context) => AnalysisBloc()..add(FetchAnalysisData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            buildWhen: (_, current) =>
                (current as AnalysisState).rebuildNUmber == 0,
            bloc: BlocProvider.of<AnalysisBloc>(context),
            builder: (context, state) {
              if (state is AnalysisLoading) {
                return const LoadingScreen();
              } else if (state is AnalysisLoaded) {
                return AnalysisView(
                  analysisModel: state.analysisModel!,
                );
              } else if (state is AnalysisLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<AnalysisBloc>(context)
                        .add(FetchAnalysisData());
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}

class AnalysisView extends StatefulWidget {
  final AnalysisModel? analysisModel;
  const AnalysisView({Key? key, this.analysisModel}) : super(key: key);

  @override
  State<AnalysisView> createState() => _AnalysisViewState();
}

class _AnalysisViewState extends State<AnalysisView> {
  bool useTags1 = false;
  bool useTags2 = false;

  bool choseMeterType = false;
  bool enableEndDateTime1 = false;
  bool enableEndDateTime2 = false;
  bool enableEndDateTime3 = false;
  bool enableDateGroup1 = false;
  bool enableDateGroup2 = false;
  bool enableDateGroup3 = false;
  DateTime startDateTime1 = DateTime.now();
  DateTime startDateTime2 = DateTime.now();
  DateTime startDateTime3 = DateTime.now();
  DateTime endDateTime1 = DateTime.now();
  DateTime endDateTime2 = DateTime.now();
  DateTime endDateTime3 = DateTime.now();

  TextEditingController endDateTimeTextEditingController1 =
      TextEditingController();
  TextEditingController endDateTimeTextEditingController2 =
      TextEditingController();
  TextEditingController endDateTimeTextEditingController3 =
      TextEditingController();

  TextEditingController startDateTimeTextEditingController1 =
      TextEditingController();
  TextEditingController startDateTimeTextEditingController2 =
      TextEditingController();
  TextEditingController startDateTimeTextEditingController3 =
      TextEditingController();

  StreamController<int> stream1 = StreamController.broadcast();
  StreamController<int> stream2 = StreamController.broadcast();
  StreamController<int> stream3 = StreamController.broadcast();

  //#region constants
  Map<int, String> buildings = <int, String>{};
  Map<int, String> meters = <int, String>{};
  Map<int, String> tags = <int, String>{};
  Map<int, String> meterTypes = <int, String>{};
  Map<int, String> parameters = <int, String>{};
  //#endregion

  //#region MultiDateConsumption

  Map<int, int> metersByBuilding1 = <int, int>{};
  Map<int, int> metersByType1 = <int, int>{};
  List<String> meterByBuilding1 = [];

  String buildingSelection1 = '';
  String meterTypeSelection1 = '';

  List<int> meterIdsSelection1 = [];
  int tagIdSelection1 = 0;
  int dateIDGroup1 = 0;
  String startDate1 = '';
  String endDate1 = '';

  void getMeterByBuilding1() {
    meterByBuilding1.clear();
    if (buildingSelection1.isEmpty && meterTypeSelection1.isEmpty) {
      meterByBuilding1 = meters.values.toList();
    } else {
      List<int> metersIdByBuilding = [];
      List<int> metersIdByType = [];
      List<int> metersId = [];
      if (buildingSelection1.isNotEmpty) {
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingSelection1);
        metersIdByBuilding = List<int>.from(metersByBuilding1.keys
            .where((element) => metersByBuilding1[element] == buildingId));
      }
      if (meterTypeSelection1.isNotEmpty) {
        var meterTypeId = meterTypes.keys.firstWhere(
            (element) => meterTypes[element] == meterTypeSelection1);
        metersIdByType = List<int>.from(metersByType1.keys
            .where((element) => metersByType1[element] == meterTypeId));
      }
      if (metersIdByBuilding.isNotEmpty && metersIdByType.isNotEmpty) {
        //List<int> loop=metersIdByBuilding.length>metersIdByType.length? metersIdByBuilding:metersIdByType;
        if (metersIdByBuilding.length > metersIdByType.length) {
          for (var item in metersIdByBuilding) {
            if (metersIdByType.contains(item)) metersId.add(item);
          }
        } else {
          for (var item in metersIdByType) {
            if (metersIdByBuilding.contains(item)) metersId.add(item);
          }
        }
      } else {
        metersId = metersIdByBuilding + metersIdByType;
      }

      for (int i = 0; i < metersId.length; i++) {
        if (!meterByBuilding1.contains(meters[metersId[i]]!)) {
          meterByBuilding1.add(meters[metersId[i]]!);
        }
      }
    }
  }
  //#endregion

  //#region MultipleMeterReport

  Map<int, int> metersByBuilding2 = <int, int>{};
  Map<int, int> metersByType2 = <int, int>{};
  List<String> meterByBuilding2 = [];

  String buildingSelection2 = '';
  String meterTypeSelection2 = '';

  List<int> meterIdSelection2 = [];
  List<int> tagIdSelection2 = [];
  int dateIDGroup2 = 0;
  String startDate2 = '';
  String endDate2 = '';

  void getMeterByBuilding2() {
    meterByBuilding2.clear();
    if (buildingSelection2.isEmpty && meterTypeSelection2.isEmpty) {
      meterByBuilding2 = meters.values.toList();
    } else {
      List<int> metersIdByBuilding = [];
      List<int> metersIdByType = [];
      List<int> metersId = [];
      if (buildingSelection2.isNotEmpty) {
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingSelection2);
        metersIdByBuilding = List<int>.from(metersByBuilding2.keys
            .where((element) => metersByBuilding2[element] == buildingId));
      }
      if (meterTypeSelection2.isNotEmpty) {
        var meterTypeId = meterTypes.keys.firstWhere(
            (element) => meterTypes[element] == meterTypeSelection2);
        metersIdByType = List<int>.from(metersByType2.keys
            .where((element) => metersByType2[element] == meterTypeId));
      }
      if (metersIdByBuilding.isNotEmpty && metersIdByType.isNotEmpty) {
        //List<int> loop=metersIdByBuilding.length>metersIdByType.length? metersIdByBuilding:metersIdByType;
        if (metersIdByBuilding.length > metersIdByType.length) {
          for (var item in metersIdByBuilding) {
            if (metersIdByType.contains(item)) metersId.add(item);
          }
        } else {
          for (var item in metersIdByType) {
            if (metersIdByBuilding.contains(item)) metersId.add(item);
          }
        }
      } else {
        metersId = metersIdByBuilding + metersIdByType;
      }

      for (int i = 0; i < metersId.length; i++) {
        if (!meterByBuilding2.contains(meters[metersId[i]]!)) {
          meterByBuilding2.add(meters[metersId[i]]!);
        }
      }
    }

    //setState(() {});
  }
  //#endregion

  //#region ParameterReport

  Map<int, int> metersByBuilding3 = <int, int>{};
  Map<int, int> metersByType3 = <int, int>{};
  List<String> meterByBuilding3 = [];

  String buildingSelection3 = '';
  String meterTypeSelection3 = '';

  List<int> meterIdSelection3 = [];
  List<int> tagIdSelection3 = [0];
  int parameterId = 0;
  int dateIDGroup3 = 0;
  String startDate3 = '';
  String endDate3 = '';

  void getMeterByBuilding3() {
    meterByBuilding3.clear();
    if (buildingSelection3.isEmpty && meterTypeSelection3.isEmpty) {
      meterByBuilding3 = meters.values.toList();
    } else {
      List<int> metersIdByBuilding = [];
      List<int> metersIdByType = [];
      List<int> metersId = [];
      if (buildingSelection3.isNotEmpty) {
        var buildingId = buildings.keys
            .firstWhere((element) => buildings[element] == buildingSelection3);
        metersIdByBuilding = List<int>.from(metersByBuilding3.keys
            .where((element) => metersByBuilding3[element] == buildingId));
      }
      if (meterTypeSelection3.isNotEmpty) {
        var meterTypeId = meterTypes.keys.firstWhere(
            (element) => meterTypes[element] == meterTypeSelection3);
        metersIdByType = List<int>.from(metersByType3.keys
            .where((element) => metersByType3[element] == meterTypeId));
      }
      if (metersIdByBuilding.isNotEmpty && metersIdByType.isNotEmpty) {
        //List<int> loop=metersIdByBuilding.length>metersIdByType.length? metersIdByBuilding:metersIdByType;
        if (metersIdByBuilding.length > metersIdByType.length) {
          for (var item in metersIdByBuilding) {
            if (metersIdByType.contains(item)) metersId.add(item);
          }
        } else {
          for (var item in metersIdByType) {
            if (metersIdByBuilding.contains(item)) metersId.add(item);
          }
        }
      } else {
        metersId = metersIdByBuilding + metersIdByType;
      }

      for (int i = 0; i < metersId.length; i++) {
        if (!meterByBuilding3.contains(meters[metersId[i]]!)) {
          meterByBuilding3.add(meters[metersId[i]]!);
        }
      }
    }

    //setState(() {});
  }
  //#endregion

  @override
  void initState() {
    //#region Constants
    buildings = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.buildingId!).toList(),
        widget.analysisModel!.meters!.map((e) => e.buildingName!).toList());
    meters = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.name!).toList());
    tags = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.tagId!).toList(),
        widget.analysisModel!.meters!.map((e) => e.tagName!).toList());
    meterTypes = Map.fromIterables(
        widget.analysisModel!.meterTypes!.map((e) => e.id!).toList(),
        widget.analysisModel!.meterTypes!.map((e) => e.name!).toList());
    parameters = Map.fromIterables(
        widget.analysisModel!.parameters!.map((e) => e.id!).toList(),
        widget.analysisModel!.parameters!.map((e) => e.name!).toList());

    //#endregion

    //#region MultiDateConsumption

    metersByBuilding1 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.buildingId!).toList());

    metersByType1 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.meterTypeId!).toList());
    getMeterByBuilding1();
    //#endregion

    //#region MultipleMeterReport

    metersByBuilding2 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.buildingId!).toList());
    metersByType2 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.meterTypeId!).toList());
    getMeterByBuilding2();
    //#endregion

    //#region ParameterReport

    metersByBuilding3 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.buildingId!).toList());

    metersByType3 = Map.fromIterables(
        widget.analysisModel!.meters!.map((e) => e.id!).toList(),
        widget.analysisModel!.meters!.map((e) => e.meterTypeId!).toList());
    getMeterByBuilding3();
    //#endregion

    //#region MultipleMeterReport

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final Size _size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          SimpleExpandablePanel(
            title: StringsManager.two_dates_consumption_compare.tr(),
            expanded: Container(
              color: AppColors.white,
              child: Column(
                children: [
                  SizedBox(
                      height: Responsive.isMobile(context)
                          ? //AppSettings.userType == 1 ?
                          505
                          // : 400
                          : 280, //_size.height * 0.33,
                      // height: 200,
                      child: Flex(
                        direction: Responsive.isMobile(context)
                            ? Axis.vertical
                            : Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 48,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                //AppSettings.userType == 1 ?
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream1,
                                    onSelected: (value) {
                                      buildingSelection1 = value;
                                      //print(value);
                                      stream1.add(2);
                                      getMeterByBuilding1();
                                      setState(() {});
                                    },
                                    enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.building.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: buildings.values.toList(),
                                  ),
                                ),
                                //: const SizedBox(),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream1,
                                    onSelected: (value) {
                                      // print(value);
                                      meterTypeSelection1 = value;
                                      stream1.add(2);
                                      getMeterByBuilding1();
                                      setState(() {});
                                    },
                                    enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter_type.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: meterTypes.values.toList(),
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream1,
                                    onSelected: (value) {
                                      // print(value);
                                      meterIdsSelection1 = [];

                                      meterIdsSelection1.add(meters.keys
                                          .firstWhere((element) =>
                                              meters[element] == value));
                                      setState(() {});
                                    },
                                    enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: meterByBuilding1,
                                  ),
                                ),
                                //AppSettings.userType == 1 ?
                                Flexible(
                                  flex: 1,
                                  fit: FlexFit.loose,
                                  child: Flex(
                                    direction: Axis.vertical,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        flex: 10,
                                        fit: FlexFit.loose,
                                        child: CheckboxListTile(
                                          title: Transform.translate(
                                              offset: const Offset(-20, 0),
                                              child: Text(
                                                StringsManager.tags.tr(),
                                              )),
                                          visualDensity: const VisualDensity(
                                              horizontal: -2, vertical: -4),
                                          value: useTags1,
                                          contentPadding: EdgeInsets.zero,
                                          onChanged: (newValue) {
                                            setState(() {
                                              useTags1 = newValue!;
                                            });
                                          },
                                          controlAffinity: ListTileControlAffinity
                                              .leading, //  <-- leading Checkbox
                                        ),
                                      ),
                                      Flexible(
                                        flex: Responsive.isMobile(context)
                                            ? 8
                                            : 11,
                                        fit: FlexFit.loose,
                                        child: SimpleDropDown(
                                          stream: stream1,
                                          onSelected: (value) {
                                            // print(value);
                                            meterIdsSelection1 = [];
                                            tagIdSelection1 = tags.keys
                                                .firstWhere((element) =>
                                                    tags[element] == value);
                                            for (var element in widget
                                                .analysisModel!.meters!) {
                                              if (element.tagId ==
                                                  tagIdSelection1) {
                                                meterIdsSelection1
                                                    .add(element.id!);
                                              }
                                            }
                                            setState(() {});
                                          },
                                          enable: useTags1,
                                          defaultText: StringsManager.select_item.tr(),
                                          items: tags.values.toList(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                /*: (!Responsive.isMobile(context))
                                        ? getCharButtons1()
                                        : const SizedBox()*/
                              ],
                            ),
                          ),
                          Flexible(
                            fit: FlexFit.loose,
                            flex: (/*AppSettings.userType == 1 ||*/
                                    !Responsive.isMobile(context))
                                ? 48
                                : 51, //28
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    textEditingController:
                                        startDateTimeTextEditingController1,
                                    onSelected: (value) {
                                      if (value != null) {
                                        startDate1 = value.toIso8601String();
                                        startDateTime1 = value;
                                        enableEndDateTime1 = true;
                                        endDateTime1 =
                                            value.add(const Duration(days: 1));
                                        endDateTimeTextEditingController1
                                            .clear();
                                      }

                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_1.tr(),
                                    startDatetime: DateTime(2022),
                                    endDatetime: DateTime(2050),

                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    onSelected: (value) {
                                      // print(value);
                                      if (value != null) {
                                        endDate1 = value.toIso8601String();
                                        endDateTime1 = value;
                                        enableDateGroup1 = true;
                                      }
                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_2.tr(),
                                    startDatetime: startDateTime1,
                                    endDatetime: DateTime(2050),
                                    initialDate: startDateTime1,
                                    enable: enableEndDateTime1,
                                    textEditingController:
                                        endDateTimeTextEditingController1,
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                const SizedBox(
                                  height: 0,
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream1,
                                    enable: enableDateGroup1,
                                    onSelected: (value) {
                                      // print(value);
                                      dateIDGroup1 = getDateIdGroup(value);
                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_group.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items:  [
                                      StringsManager.hourly.tr(),
                                      StringsManager.daily.tr(),
                                      StringsManager.weekly.tr(),
                                      StringsManager.meter_type.tr(),
                                      StringsManager.yearly.tr()
                                    ],
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.tight,
                                  flex: 1,
                                  child: getCharButtons1(),
                                )
/*                                (AppSettings.userType == 1 ||
                                        Responsive.isMobile(context))
                                    ? Flexible(
                                        fit: FlexFit.tight,
                                        flex: 1,
                                        child: getCharButtons1(),
                                      )
                                    : const SizedBox(),*/
                              ],
                            ),
                          ),
                        ],
                      )),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: BlocBuilder(
                        buildWhen: (_, current) =>
                            (current as AnalysisState).rebuildNUmber == 2,
                        bloc: BlocProvider.of<AnalysisBloc>(context),
                        builder: (context, state) {
                          if (state is AnalysisLoading &&
                              state.rebuildNUmber == 2) {
                            return const LoaderWidget();
                          } else if (state is AnalysisLoadError &&
                              state.rebuildNUmber == 2) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: SimpleErrorWidget(
                                type: state.error.errorType,
                                body: state.error.msg,
                                backgroundColor: Colors.transparent,
                                textColor: Colors.redAccent,
                                canClose: false,
                              ),
                            );
                          } else if (state is AnalysisLoaded &&
                              state.rebuildNUmber == 2) {
                            Map<String, double> graph = <String, double>{};
                            graph = Map.fromIterables(
                                state.multiDateConsumptionModel!.graph!.details!
                                    .map((e) => e.date!),
                                state.multiDateConsumptionModel!.graph!.details!
                                    .map((e) => e.value!));
                            return ColumnChart(
                              title: state
                                  .multiDateConsumptionModel!.graph!.graphName!,
                              data: graph,
                              xAxisTitle: state
                                      .multiDateConsumptionModel!.graph!.unit ??
                                  "",
                              benchmark: _getBenchmark(
                                  state.multiDateConsumptionModel!.benchmark,
                                  dateIDGroup1),
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                  ),

/*          Responsive(
                            mobile: ConsumptionScreenGridView(
                              crossAxisCount: _size.width < 650 ? 1 : 2,
                              childAspectRatio: _size.width < 650 ? 4 : 3,
                            ),
                            tablet: ConsumptionScreenGridView(),
                            desktop: ConsumptionScreenGridView(
                              childAspectRatio: _size.width < 1400 ? 4 : 3,
                            ),
                          ),*/
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          SimpleExpandablePanel(
            title: StringsManager.analysis_graph_for_comparing_consumption.tr(),
            expanded: Container(
              color: AppColors.white,
              child: Column(
                children: [
                  SizedBox(
                      height: Responsive.isMobile(context)
                          ? //AppSettings.userType == 1 ?
                          505
                          // : 400
                          : 280, //_size.height * 0.33,
                      // height: 200,
                      child: Flex(
                        direction: Responsive.isMobile(context)
                            ? Axis.vertical
                            : Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 48,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                /*AppSettings.userType == 1
                                    ?*/
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream2,
                                    onSelected: (value) {
                                      buildingSelection2 = value;
                                      // print(value);
                                      getMeterByBuilding2();
                                      stream2.add(3);
                                      setState(() {});
                                    },
                                    enable: !useTags2,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.building.tr(),
                                    items: buildings.values.toList(),
                                  ),
                                ),
                                // : const SizedBox(),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream2,
                                    onSelected: (value) {
                                      meterTypeSelection2 = value;
                                      getMeterByBuilding2();
                                      choseMeterType = true;
                                      stream2.add(3);
                                      setState(() {});
                                    },
                                    enable: !useTags2,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter_type.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: meterTypes.values.toList(),
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDownMultiOption(
                                    stream: stream2,
                                    onSelected: (value) {
                                      // print(value);
                                      meterIdSelection2 = [];
                                      for (var meterName in value) {
                                        meterIdSelection2.add(meters.keys
                                            .firstWhere((element) =>
                                                meters[element] == meterName));
                                      }

                                      setState(() {});
                                    },
                                    enable: !useTags2 && choseMeterType,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    itemsOptions: meterByBuilding2,
                                  ),
                                ),
                                /*  AppSettings.userType == 1
                                    ? */
                                Flexible(
                                  flex: 1,
                                  fit: FlexFit.loose,
                                  child: Flex(
                                    direction: Axis.vertical,
                                    children: [
                                      /*            const SizedBox(
                                              height: 5,
                                            ),*/
                                      Flexible(
                                        flex: 10,
                                        fit: FlexFit.loose,
                                        child: CheckboxListTile(
                                          title: Transform.translate(
                                              offset: const Offset(-20, 0),
                                              child: Text(
                                                StringsManager.tags.tr(),
                                              )),
                                          visualDensity: const VisualDensity(
                                              horizontal: -2, vertical: -4),
                                          value: useTags2,
                                          contentPadding: EdgeInsets.zero,
                                          onChanged: (newValue) {
                                            setState(() {
                                              useTags2 = newValue!;
                                            });
                                          },
                                          controlAffinity: ListTileControlAffinity
                                              .leading, //  <-- leading Checkbox
                                        ),
                                      ),
                                      Flexible(
                                        fit: FlexFit.loose,
                                        flex: Responsive.isMobile(context)
                                            ? 8
                                            : 11,
                                        child: SimpleDropDownMultiOption(
                                          stream: stream2,
                                          onSelected: (value) {
                                            // print(value);
                                            tagIdSelection2 = [];
                                            meterIdSelection2 = [];
                                            for (var meterName in value) {
                                              tagIdSelection2.add(tags.keys
                                                  .firstWhere((element) =>
                                                      tags[element] ==
                                                      meterName));
                                            }

                                            for (int tagId in tagIdSelection2) {
                                              for (var element in widget
                                                  .analysisModel!.meters!) {
                                                if (element.tagId == tagId) {
                                                  meterIdSelection2
                                                      .add(element.id!);
                                                }
                                              }
                                            }
                                            setState(() {});
                                          },
                                          enable: useTags2,
                                          defaultText: StringsManager.select_item.tr(),
                                          itemsOptions: tags.values.toList(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                /*          : (!Responsive.isMobile(context))
                                        ? getCharButtons2()
                                        : const SizedBox()*/
                              ],
                            ),
                          ),
                          Flexible(
                            fit: FlexFit.loose,
                            flex: (/*AppSettings.userType == 1 ||*/
                                    !Responsive.isMobile(context))
                                ? 48
                                : 51,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    textEditingController:
                                        startDateTimeTextEditingController2,
                                    onSelected: (value) {
                                      if (value != null) {
                                        startDate2 = value.toIso8601String();
                                        startDateTime2 = value;
                                        enableEndDateTime2 = true;
                                        endDateTime2 =
                                            value.add(const Duration(days: 1));
                                        endDateTimeTextEditingController2
                                            .clear();
                                      }

                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.start_date_time.tr(),
                                    startDatetime: DateTime(2022),
                                    endDatetime: DateTime(2050),

                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    onSelected: (value) {
                                      // print(value);
                                      if (value != null) {
                                        endDate2 = value.toIso8601String();
                                        endDateTime2 = value;
                                        enableDateGroup2 = true;
                                      }
                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label:  StringsManager.end_date_time.tr(),
                                    startDatetime: startDateTime2,
                                    endDatetime: DateTime(2050),
                                    initialDate: startDateTime2,
                                    enable: enableEndDateTime2,
                                    textEditingController:
                                        endDateTimeTextEditingController2,
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                const SizedBox(
                                  height: 0,
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream2,
                                    enable: enableDateGroup2,
                                    onSelected: (value) {
                                      // print(value);
                                      dateIDGroup2 = getDateIdGroup(value);
                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label:  StringsManager.date_group.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: getGroupType(),
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.tight,
                                  flex: 1,
                                  child: getCharButtons2(),
                                ),
                                /*(AppSettings.userType == 1 ||
                                        Responsive.isMobile(context))
                                    ? Flexible(
                                        fit: FlexFit.tight,
                                        flex: 1,
                                        child: getCharButtons2(),
                                      )
                                    : const SizedBox(),*/
                              ],
                            ),
                          ),
                        ],
                      )),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: BlocBuilder(
                        buildWhen: (_, current) =>
                            (current as AnalysisState).rebuildNUmber == 1,
                        bloc: BlocProvider.of<AnalysisBloc>(context),
                        builder: (context, state) {
                          if (state is AnalysisLoading &&
                              state.rebuildNUmber == 1) {
                            return const LoaderWidget();
                          } else if (state is AnalysisLoadError &&
                              state.rebuildNUmber == 1) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: SimpleErrorWidget(
                                type: state.error.errorType,
                                body: state.error.msg,
                                backgroundColor: Colors.transparent,
                                textColor: Colors.redAccent,
                                canClose: false,
                              ),
                            );
                          } else if (state is AnalysisLoaded &&
                              state.rebuildNUmber == 1) {
                            List<String> columnSeriesTitle = [];
                            for (var element
                                in state.multipleMeterReport!.result!) {
                              if (useTags2) {
                                columnSeriesTitle
                                    .add(tags[element.tagId] ?? '');
                              } else {
                                columnSeriesTitle
                                    .add(meters[element.meterIds!.first] ?? '');
                              }
                            }
                            return AnalysisColumnSpacing(
                              title: state.multipleMeterReport!.result!.first
                                  .graph!.graphName!,
                              data: state.multipleMeterReport!.result!,
                              columnSeriesTitle: columnSeriesTitle,
                              // xAxisTitle: state.multiDateConsumptionModel!.graph!.unit!,
                              benchmark: _getBenchmark(
                                  state.multipleMeterReport!.result!.first
                                      .benchmark!,
                                  dateIDGroup2),
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                  ),
/*          Responsive(
                            mobile: ConsumptionScreenGridView(
                              crossAxisCount: _size.width < 650 ? 1 : 2,
                              childAspectRatio: _size.width < 650 ? 4 : 3,
                            ),
                            tablet: ConsumptionScreenGridView(),
                            desktop: ConsumptionScreenGridView(
                              childAspectRatio: _size.width < 1400 ? 4 : 3,
                            ),
                          ),*/
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          SimpleExpandablePanel(
            title: StringsManager.parameters_comparing.tr(),
            expanded: Container(
              color: AppColors.white,
              child: Column(
                children: [
                  SizedBox(
                      height: Responsive.isMobile(context)
                          ? // AppSettings.userType == 1 ? 560:
                          505 // 400
                          : 280, // _size.height * 0.33,
                      // height: 200,
                      child: Flex(
                        direction: Responsive.isMobile(context)
                            ? Axis.vertical
                            : Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 48,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                /* AppSettings.userType == 1
                                    ?*/
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream3,
                                    onSelected: (value) {
                                      buildingSelection3 = value;
                                      //print(value);
                                      stream3.add(2);
                                      getMeterByBuilding3();
                                      setState(() {});
                                    },
                                    //enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.building.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: buildings.values.toList(),
                                  ),
                                ),
                                //  : const SizedBox(),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream3,
                                    onSelected: (value) {
                                      // print(value);
                                      meterTypeSelection3 = value;
                                      stream3.add(2);
                                      getMeterByBuilding3();
                                      setState(() {});
                                    },
                                    // enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter_type.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: meterTypes.values.toList(),
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream3,
                                    onSelected: (value) {
                                      // print(value);
                                      meterIdSelection3 = [];
                                      meterIdSelection3.add(meters.keys
                                          .firstWhere((element) =>
                                              meters[element] == value));
                                      /*for (var meterName in value) {
                                        meterIdSelection3.add(meters.keys
                                            .firstWhere((element) =>
                                                meters[element] == meterName));
                                      }*/

                                      setState(() {});
                                    },
                                    //enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.meter.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: meterByBuilding3,
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream3,
                                    onSelected: (value) {
                                      parameterId = parameters.keys.firstWhere(
                                          (element) =>
                                              parameters[element] == value);
                                      //print(value);
                                    },
                                    //enable: !useTags1,
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.parameter.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: parameters.values.toList(),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Flexible(
                            fit: FlexFit.loose,
                            flex: (/*AppSettings.userType == 1 ||*/
                                    !Responsive.isMobile(context))
                                ? 48
                                : 51,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    textEditingController:
                                        startDateTimeTextEditingController3,
                                    onSelected: (value) {
                                      if (value != null) {
                                        startDate3 = value.toIso8601String();
                                        startDateTime3 = value;
                                        enableEndDateTime3 = true;
                                        endDateTime3 =
                                            value.add(const Duration(days: 1));
                                        endDateTimeTextEditingController3
                                            .clear();
                                      }

                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_1.tr(),
                                    startDatetime: DateTime(2022),
                                    endDatetime: DateTime(2050),

                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDataTimePicker(
                                    onSelected: (value) {
                                      // print(value);
                                      if (value != null) {
                                        endDate3 = value.toIso8601String();
                                        endDateTime3 = value;
                                        enableDateGroup3 = true;
                                      }
                                      setState(() {});
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_2.tr(),
                                    startDatetime: startDateTime3,
                                    endDatetime: DateTime(2050),
                                    initialDate: startDateTime3,
                                    enable: enableEndDateTime3,
                                    textEditingController:
                                        endDateTimeTextEditingController3,
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                  ),
                                ),
                                const SizedBox(
                                  height: 0,
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 1,
                                  child: SimpleDropDown(
                                    stream: stream3,
                                    enable: enableDateGroup3,
                                    onSelected: (value) {
                                      // print(value);
                                      dateIDGroup3 = getDateIdGroup(value);
                                    },
                                    defaultText: StringsManager.select_item.tr(),
                                    label: StringsManager.date_group.tr(),
                                    //isCentered: false,
                                    // defaultText: "Choose category",
                                    items: getGroupType3(),
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.tight,
                                  flex: 1,
                                  child: getCharButtons3(),
                                )
                                /*(AppSettings.userType == 1 ||
                                        Responsive.isMobile(context))
                                    ? Flexible(
                                        fit: FlexFit.tight,
                                        flex: 1,
                                        child: getCharButtons3(),
                                      )
                                    : const SizedBox(),*/
                              ],
                            ),
                          ),
                        ],
                      )),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: BlocBuilder(
                        buildWhen: (_, current) =>
                            (current as AnalysisState).rebuildNUmber == 3,
                        bloc: BlocProvider.of<AnalysisBloc>(context),
                        builder: (context, state) {
                          if (state is AnalysisLoading &&
                              state.rebuildNUmber == 3) {
                            return const LoaderWidget();
                          } else if (state is AnalysisLoadError &&
                              state.rebuildNUmber == 3) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: SimpleErrorWidget(
                                type: state.error.errorType,
                                body: state.error.msg,
                                backgroundColor: Colors.transparent,
                                textColor: Colors.redAccent,
                                canClose: false,
                              ),
                            );
                          } else if (state is AnalysisLoaded &&
                              state.rebuildNUmber == 3) {
                            Map<String, double> graph = <String, double>{};
                            graph = Map.fromIterables(
                                state.parameterReportModel!.graph!.details!
                                    .map((e) => e.date!),
                                state.parameterReportModel!.graph!.details!
                                    .map((e) => e.value!));
                            return ColumnChart(
                              title:
                                  state.parameterReportModel!.graph!.graphName!,
                              data: graph,
                              xAxisTitle:
                                  state.parameterReportModel!.graph!.unit ?? "",
/*                              benchmark: _getBenchmark(
                                  state.parameterReportModel!.benchmark!,
                                  dateIDGroup1),*/
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    stream1.close();
    stream2.close();
    super.dispose();
  }

  Widget getCharButtons1() {
    return Padding(
      padding: const EdgeInsets.only(top: 25.0, left: 8.8),
      child: Row(
        children: [
          BlocBuilder(
            buildWhen: (_, current) =>
                (current as AnalysisState).rebuildNUmber == 2,
            bloc: BlocProvider.of<AnalysisBloc>(context),
            builder: (context, state) {
              if (state is AnalysisLoading) {
                return ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.grey)),
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              } else {
                return ElevatedButton(
                  onPressed: () {
                    if (((meterIdsSelection1.isNotEmpty && !useTags1) ||
                            (tagIdSelection1 != 0 && useTags1)) &&
                        dateIDGroup1 != 0 &&
                        startDate1.isNotEmpty &&
                        endDate1.isNotEmpty) {
                      BlocProvider.of<AnalysisBloc>(context).add(
                          FetchMultiDateConsumptionData(
                              multiDateConsumptionModel:
                                  MultiDateConsumptionModel(
                                      meterIds: (meterIdsSelection1.isEmpty)
                                          ? [0]
                                          : meterIdsSelection1,
                                      tagId: useTags1 ? tagIdSelection1 : 0,
                                      dateGroup: dateIDGroup1,
                                      date1: startDate1,
                                      date2: endDate1)));
                    } else {
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar( SnackBar(
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        duration: Duration(milliseconds: 2000),
                        content: Text(StringsManager.please_enter_all_required_information.tr()),
                      ));
                    }
                  },
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              }
            },
          ),
          const SizedBox(
            width: 15,
          ),
          ElevatedButton(
            onPressed: () {
              stream1.add(1);

              endDateTimeTextEditingController1.clear();

              startDateTimeTextEditingController1.clear();
              useTags1 = false;
            },
            style: ButtonStyle(
                backgroundColor:
                    MaterialStateProperty.all<Color>(Colors.redAccent)),
            child: Text(
              StringsManager.reset.tr(),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  // fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          )
        ],
      ),
    );
  }

  Widget getCharButtons2() {
    return Padding(
      padding: const EdgeInsets.only(top: 25.0, left: 8.8),
      child: Row(
        children: [
          BlocBuilder(
            buildWhen: (_, current) =>
                (current as AnalysisState).rebuildNUmber == 1,
            bloc: BlocProvider.of<AnalysisBloc>(context),
            builder: (context, state) {
              if (state is AnalysisLoading) {
                return ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.grey)),
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              } else {
                return ElevatedButton(
                  onPressed: () {
                    if (((meterIdSelection2.isNotEmpty && !useTags2) ||
                            (tagIdSelection2.isNotEmpty && useTags2)) &&
                        dateIDGroup2 != 0 &&
                        startDate2.isNotEmpty &&
                        endDate2.isNotEmpty) {
                      BlocProvider.of<AnalysisBloc>(context).add(
                          FetchMultipleMeterReportData(
                              multipleMeterReport: MultiDateRequestModel(
                                  meterIds: (meterIdSelection2.isEmpty)
                                      ? [0]
                                      : meterIdSelection2,
                                  tagIds: useTags2 ? tagIdSelection2 : [],
                                  dateGrouping: dateIDGroup2,
                                  date1: startDate2,
                                  date2: endDate2)));
                    } else {
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar( SnackBar(
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        duration: Duration(milliseconds: 2000),
                        content: Text(StringsManager.please_enter_all_required_information.tr()),
                      ));
                    }
                  },
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              }
            },
          ),
          const SizedBox(
            width: 15,
          ),
          ElevatedButton(
            onPressed: () {
              stream2.add(1);

              endDateTimeTextEditingController2.clear();

              startDateTimeTextEditingController2.clear();
              useTags2 = false;
            },
            style: ButtonStyle(
                backgroundColor:
                    MaterialStateProperty.all<Color>(Colors.redAccent)),
            child: Text(
              StringsManager.reset.tr(),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  // fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          )
        ],
      ),
    );
  }

  Widget getCharButtons3() {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0, left: 8.8),
      child: Row(
        children: [
          BlocBuilder(
            buildWhen: (_, current) =>
                (current as AnalysisState).rebuildNUmber == 3,
            bloc: BlocProvider.of<AnalysisBloc>(context),
            builder: (context, state) {
              if (state is AnalysisLoading) {
                return ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.grey)),
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              } else {
                return ElevatedButton(
                  onPressed: () {
                    if (meterIdSelection3.isNotEmpty &&
                        dateIDGroup3 != 0 &&
                        parameterId != 0 &&
                        startDate3.isNotEmpty &&
                        endDate3.isNotEmpty) {
                      BlocProvider.of<AnalysisBloc>(context).add(
                          FetchParameterReportData(
                              parameterReportModel: ParameterReportModel(
                                  meterIds: (meterIdSelection3.isEmpty)
                                      ? [0]
                                      : meterIdSelection3,
                                  tagIds: useTags2 ? tagIdSelection2 : [0],
                                  parameterId: parameterId,
                                  dateGrouping: dateIDGroup3,
                                  date1: startDate3,
                                  date2: endDate3)));
                    } else {
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar( SnackBar(
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5))),
                        duration: Duration(milliseconds: 2000),
                        content: Text(StringsManager.please_enter_all_required_information.tr()),
                      ));
                    }
                  },
                  child: Text(
                    StringsManager.view_data.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                );
              }
            },
          ),
          const SizedBox(
            width: 15,
          ),
          ElevatedButton(
            onPressed: () {
              stream3.add(1);

              endDateTimeTextEditingController3.clear();

              startDateTimeTextEditingController3.clear();
            },
            style: ButtonStyle(
                backgroundColor:
                    MaterialStateProperty.all<Color>(Colors.redAccent)),
            child: Text(
              StringsManager.reset.tr(),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  // fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          )
        ],
      ),
    );
  }

  List<String> getGroupType() {
    if (endDateTime2.difference(startDateTime2).inDays < 6 / 3) {
      stream2.add(2);
      return  [StringsManager.hourly.tr(), StringsManager.daily.tr(), StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime2.difference(startDateTime2).inDays < 100 / 4) {
      stream2.add(2);
      return  [StringsManager.daily.tr(), StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime2.difference(startDateTime2).inDays < 700 / 4) {
      stream2.add(2);
      return  [StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime2.difference(startDateTime2).inDays < 2940 / 4) {
      stream2.add(2);
      return  [StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }
    stream2.add(2);
    return  [StringsManager.yearly.tr()];
  }

  List<String> getGroupType3() {
    if (endDateTime3.difference(startDateTime3).inDays < 6) {
      stream3.add(2);
      return  [StringsManager.hourly.tr(), StringsManager.daily.tr(), StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime3.difference(startDateTime3).inDays < 100) {
      stream3.add(2);
      return  [StringsManager.daily.tr(), StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime3.difference(startDateTime3).inDays < 700) {
      stream3.add(2);
      return  [StringsManager.weekly.tr(), StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }

    if (endDateTime3.difference(startDateTime3).inDays < 2940) {
      stream3.add(2);
      return  [StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }
    stream3.add(2);
    return  [StringsManager.yearly.tr()];
  }

  int getDateIdGroup(String value) {
    if (value == StringsManager.hourly.tr()) {
      return 1;
    }
    if (value == StringsManager.daily.tr()) {
      return 2;
    }
    if (value == StringsManager.weekly.tr()) {
      return 3;
    }
    if (value == StringsManager.monthly.tr()) {
      return 4;
    }
    if (value == StringsManager.yearly.tr()) {
      return 5;
    }
    return 1;
  }

  double _getBenchmark(double? benchmark, int dateIDGroup) {
    if (dateIDGroup == 1) {
      return (benchmark ?? 0.0) / 24;
    }
    if (dateIDGroup == 2) {
      return (benchmark ?? 0.0);
    }
    if (dateIDGroup == 3) {
      return (benchmark ?? 0.0) * 7;
    }
    if (dateIDGroup == 4) {
      return (benchmark ?? 0.0) * 30;
    }
    if (dateIDGroup == 5) {
      return (benchmark ?? 0.0) * 365.25;
    }
    return benchmark ?? 0.0;
  }
}
