import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_buttons.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/charts/column_chart.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loader.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/shared_widgets/simple_data_time_picker.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/consumption/blocs/consumption_bloc/consumption_bloc.dart';
import 'package:ems/features/consumption/models/consumption_data_model.dart';
import 'package:ems/features/consumption/models/consumption_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConsumptionPage extends StatelessWidget {
  const ConsumptionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);

    return EmsScaffold(
      title: StringsManager.consumption.tr(),
      body: BlocProvider(
        create: (context) => ConsumptionBloc()..add(FetchConsumptionData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            buildWhen: (_, current) => (current as ConsumptionState).rebuild,
            bloc: BlocProvider.of<ConsumptionBloc>(context),
            builder: (context, state) {
              if (state is ConsumptionLoading) {
                return const LoadingScreen();
              } else if (state is ConsumptionLoaded) {
                return ConsumptionView(
                  consumptionDataModel: state.consumptionDataModel,
                );
              } else if (state is ConsumptionLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<ConsumptionBloc>(
                      context,
                    ).add(FetchConsumptionData());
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

class ConsumptionView extends StatefulWidget {
  final ConsumptionDataModel? consumptionDataModel;
  const ConsumptionView({Key? key, this.consumptionDataModel})
    : super(key: key);

  @override
  State<ConsumptionView> createState() => _ConsumptionViewState();
}

class _ConsumptionViewState extends State<ConsumptionView> {
  bool useTags = false;
  bool enableEndDateTime = false;
  bool enableDateGroup = false;
  DateTime startDateTime = DateTime.now();
  DateTime endDateTime = DateTime.now();
  TextEditingController endDateTimeTextEditingController =
      TextEditingController();
  TextEditingController startDateTimeTextEditingController =
      TextEditingController();
  StreamController<int> stream = StreamController.broadcast();
  StreamController<bool> dropDownStream = StreamController.broadcast();

  Map<int, String> buildings = <int, String>{};
  Map<int, String> meters = <int, String>{};
  Map<int, int> metersByBuilding = <int, int>{};
  Map<int, int> metersByType = <int, int>{};
  Map<int, String> meterTypes = <int, String>{};
  Map<int, String> tags = <int, String>{};
  List<String> meterByBuilding = [];

  String buildingSelection = '';
  String meterTypeSelection = '';

  List<int> meterIdsSelection = [];
  int tagIdSelection = 0;
  int dateIDGroup = 0;
  String startDate = '';
  String endDate = '';

  @override
  void initState() {
    buildings = Map.fromIterables(
      widget.consumptionDataModel!.meters!.map((e) => e.buildingId!).toList(),
      widget.consumptionDataModel!.meters!.map((e) => e.buildingName!).toList(),
    );
    meters = Map.fromIterables(
      widget.consumptionDataModel!.meters!.map((e) => e.id!).toList(),
      widget.consumptionDataModel!.meters!.map((e) => e.name!).toList(),
    );
    metersByBuilding = Map.fromIterables(
      widget.consumptionDataModel!.meters!.map((e) => e.id!).toList(),
      widget.consumptionDataModel!.meters!.map((e) => e.buildingId!).toList(),
    );
    meterTypes = Map.fromIterables(
      widget.consumptionDataModel!.types!.map((e) => e.id!).toList(),
      widget.consumptionDataModel!.types!.map((e) => e.name!).toList(),
    );
    metersByType = Map.fromIterables(
      widget.consumptionDataModel!.meters!.map((e) => e.id!).toList(),
      widget.consumptionDataModel!.meters!.map((e) => e.meterTypeId!).toList(),
    );
    /*    List<int> test1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
    List<String> test2 = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'];

    List<int> test11 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
    List<String> test22 = [
      'meter1',
      'meter2',
      'meter3',
      'meter4',
      'meter5',
      'meter6',
      'meter7',
      'meter8',
      'meter9',
      'meter0'
    ];*/

    /*    List<int> test111 = [1, 2, 3, 4];
    List<String> test222 = ['type1', 'type2', 'type3', 'type4'];

    List<int> test00 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
    List<int> test01 = [1, 1, 1, 2, 2, 2, 2, 3, 3, 3];

    List<int> test000 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
    List<int> test010 = [1, 1, 2, 2, 2, 2, 2, 2, 2, 3];

    buildings = Map.fromIterables(test1, test2);
    meters = Map.fromIterables(test11, test22);
    metersByBuilding = Map.fromIterables(test00, test01);
    meterTypes = Map.fromIterables(test111, test222);
    metersByType = Map.fromIterables(test000, test010);*/

    tags = Map.fromIterables(
      widget.consumptionDataModel!.meters!.map((e) => e.tagId!).toList(),
      widget.consumptionDataModel!.meters!.map((e) => e.tagName!).toList(),
    );
    getMeterByBuilding();
    super.initState();
  }

  void getMeterByBuilding() {
    meterByBuilding.clear();
    if (buildingSelection.isEmpty && meterTypeSelection.isEmpty) {
      meterByBuilding = meters.values.toList();
    } else {
      List<int> metersIdByBuilding = [];
      List<int> metersIdByType = [];
      List<int> metersId = [];
      if (buildingSelection.isNotEmpty) {
        var buildingId = buildings.keys.firstWhere(
          (element) => buildings[element] == buildingSelection,
        );
        metersIdByBuilding = List<int>.from(
          metersByBuilding.keys.where(
            (element) => metersByBuilding[element] == buildingId,
          ),
        );
      }
      if (meterTypeSelection.isNotEmpty) {
        var meterTypeId = meterTypes.keys.firstWhere(
          (element) => meterTypes[element] == meterTypeSelection,
        );
        metersIdByType = List<int>.from(
          metersByType.keys.where(
            (element) => metersByType[element] == meterTypeId,
          ),
        );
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
        if (!meterByBuilding.contains(meters[metersId[i]]!)) {
          meterByBuilding.add(meters[metersId[i]]!);
        }
      }
    }
    // setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    //final Size _size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          EmsEntrance(
            child: EmsPanel(
              padding: const EdgeInsets.fromLTRB(12, 18, 12, 14),
              child: SizedBox(
                height: Responsive.isMobile(context)
                    ? // AppSettings.userType == 1 ? 560:
                      600 // 400
                    : 300, // _size.height * 0.33,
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
                            ? */
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 1,
                            child: SimpleDropDown(
                              stream: stream,
                              onSelected: (value) {
                                buildingSelection = value;
                                // print(value);
                                getMeterByBuilding();
                                stream.add(2);
                                setState(() {});
                              },

                              enable: !useTags,
                              defaultText: StringsManager.select_item.tr(),
                              label: StringsManager.building.tr(),
                              //isCentered: false,
                              // defaultText: "Choose category",
                              // selectedItem: buildings.values.first,
                              items: buildings.values.toList(),
                            ),
                          ),
                          //: const SizedBox(),
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 1,
                            child: SimpleDropDown(
                              stream: stream,
                              onSelected: (value) {
                                meterTypeSelection = value;
                                getMeterByBuilding();
                                stream.add(2);
                                // print(value);
                              },
                              enable: !useTags,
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
                              stream: stream,
                              onSelected: (value) {
                                // print(value);
                                meterIdsSelection = [];

                                meterIdsSelection.add(
                                  meters.keys.firstWhere(
                                    (element) => meters[element] == value,
                                  ),
                                );
                                setState(() {});
                              },
                              enable: !useTags,
                              defaultText: StringsManager.select_item.tr(),
                              label: StringsManager.meter.tr(),
                              //isCentered: false,
                              // defaultText: "Choose category",
                              items: meterByBuilding,
                            ),
                          ),
                          //AppSettings.userType == 1 ?
                          Flexible(
                            flex: 1,
                            fit: FlexFit.loose,
                            child: Flex(
                              direction: Axis.vertical,
                              children: [
                                Flexible(
                                  flex: 10,
                                  fit: FlexFit.loose,
                                  child: CheckboxListTile(
                                    title: Transform.translate(
                                      offset: const Offset(-20, 0),
                                      child: Text(StringsManager.tags.tr()),
                                    ),
                                    visualDensity: const VisualDensity(
                                      horizontal: -2,
                                      vertical: -4,
                                    ),
                                    value: useTags,
                                    contentPadding: EdgeInsets.zero,
                                    onChanged: (newValue) {
                                      setState(() {
                                        useTags = newValue!;
                                      });
                                    },
                                    controlAffinity: ListTileControlAffinity
                                        .leading, //  <-- leading Checkbox
                                  ),
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: Responsive.isMobile(context) ? 8 : 11,
                                  child: SimpleDropDown(
                                    stream: stream,
                                    onSelected: (value) {
                                      // print(value);

                                      meterIdsSelection = [];

                                      tagIdSelection = tags.keys.firstWhere(
                                        (element) => tags[element] == value,
                                      );

                                      for (var element
                                          in widget
                                              .consumptionDataModel!
                                              .meters!) {
                                        if (element.tagId == tagIdSelection) {
                                          meterIdsSelection.add(element.id!);
                                        }
                                      }
                                    },
                                    enable: useTags,
                                    defaultText: StringsManager.select_item
                                        .tr(),
                                    items: tags.values.toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          /*: (!Responsive.isMobile(context))
                                ? getCharButtons()
                                : const SizedBox()*/
                        ],
                      ),
                    ),
                    Flexible(
                      fit: FlexFit.loose,
                      flex:
                          ( /*AppSettings.userType == 1 ||*/ !Responsive.isMobile(
                            context,
                          ))
                          ? 48
                          : 51, //28,
                      child: Flex(
                        direction: Axis.vertical,
                        children: [
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 1,
                            child: SimpleDataTimePicker(
                              textEditingController:
                                  startDateTimeTextEditingController,
                              onSelected: (value) {
                                if (value != null) {
                                  startDate = value.toIso8601String();
                                  startDateTime = value;
                                  enableEndDateTime = true;
                                  endDateTime = value.add(
                                    const Duration(days: 1),
                                  );
                                  endDateTimeTextEditingController.clear();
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
                                  endDate = value.toIso8601String();
                                  endDateTime = value;
                                  enableDateGroup = true;
                                }
                                setState(() {});
                              },
                              defaultText: StringsManager.select_item.tr(),
                              label: StringsManager.end_date_time.tr(),
                              startDatetime: startDateTime,
                              endDatetime: DateTime(2050),
                              initialDate: startDateTime,
                              enable: enableEndDateTime,
                              textEditingController:
                                  endDateTimeTextEditingController,
                              //isCentered: false,
                              // defaultText: "Choose category",
                            ),
                          ),
                          const SizedBox(height: 0),
                          Flexible(
                            fit: FlexFit.loose,
                            flex: 1,
                            child: SimpleDropDown(
                              stream: stream,
                              enable: enableDateGroup,
                              onSelected: (value) {
                                // print(value);
                                dateIDGroup = getDateIdGroup(value);
                                setState(() {});
                              },
                              defaultText: StringsManager.select_item.tr(),
                              label: StringsManager.date_group.tr(),
                              //isCentered: false,
                              // defaultText: "Choose category",
                              items: getGroupType(),
                            ),
                          ),
                          Flexible(
                            fit: FlexFit.tight,
                            flex: 1,
                            child: getCharButtons(),
                          ),
                          /*(AppSettings.userType == 1 ||
                                Responsive.isMobile(context))
                            ? Flexible(
                                fit: FlexFit.tight,
                                flex: 1,
                                child: getCharButtons(),
                              )
                            : const SizedBox(),*/
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder(
            bloc: BlocProvider.of<ConsumptionBloc>(context),
            builder: (context, state) {
              if (state is ConsumptionLoading) {
                return const LoaderWidget();
              } else if (state is ConsumptionLoadError) {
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
              } else if (state is MeterConsumptionLoaded) {
                Map<String, double> graph = <String, double>{};
                graph = Map.fromIterables(
                  state.meterConsumptionModel!.graph!.details!.map(
                    (e) => e.date!,
                  ),
                  state.meterConsumptionModel!.graph!.details!.map(
                    (e) => e.value!,
                  ),
                );
                return EmsEntrance(
                  key: ValueKey(state.meterConsumptionModel),
                  child: EmsPanel(
                    padding: const EdgeInsets.all(12),
                    child: SizedBox(
                      height: 400, //_size.height * 0.38,
                      child: ColumnChart(
                        benchmark: _getBenchmark(
                          state.meterConsumptionModel!.benchmark!,
                          dateIDGroup,
                        ),
                        title:
                            state.meterConsumptionModel!.graph!.graphName ?? "",
                        data: graph,
                        xAxisTitle:
                            state.meterConsumptionModel!.graph!.unit ?? "",
                      ),
                    ),
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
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
    );
  }

  @override
  void dispose() {
    stream.close();
    dropDownStream.close();
    super.dispose();
  }

  Widget getCharButtons() {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 22.0, start: 8.0),
      child: Row(
        children: [
          BlocBuilder(
            bloc: BlocProvider.of<ConsumptionBloc>(context),
            builder: (context, state) {
              if (state is ConsumptionLoading) {
                return ElevatedButton(
                  onPressed: () {},
                  style: EmsButtons.solid(EmsColors.lineStrong),
                  child: Text(StringsManager.view_data.tr()),
                );
              } else {
                return ElevatedButton(
                  onPressed: () {
                    if (((meterIdsSelection.isNotEmpty && !useTags) ||
                            (tagIdSelection != 0 && useTags)) &&
                        dateIDGroup != 0 &&
                        startDate.isNotEmpty &&
                        endDate.isNotEmpty) {
                      BlocProvider.of<ConsumptionBloc>(context).add(
                        FetchMeterConsumptionData(
                          meterConsumptionModel: ConsumptionModel(
                            meterIds: (meterIdsSelection.isEmpty)
                                ? [0]
                                : meterIdsSelection,
                            tagId: useTags ? tagIdSelection : 0,
                            dateGroup: dateIDGroup,
                            date1: startDate,
                            date2: endDate,
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                          ),
                          duration: Duration(milliseconds: 2000),
                          content: Text(
                            StringsManager.please_enter_all_required_information
                                .tr(),
                          ),
                        ),
                      );
                    }
                  },
                  child: Text(StringsManager.view_data.tr()),
                );
              }
            },
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              stream.add(1);
              endDateTimeTextEditingController.clear();
              startDateTimeTextEditingController.clear();
              useTags = false;
              setState(() {});
            },
            style: EmsButtons.soft(EmsColors.danger),
            child: Text(StringsManager.reset.tr()),
          ),
        ],
      ),
    );
  }

  List<String> getGroupType() {
    if (endDateTime.difference(startDateTime).inDays < 6) {
      stream.add(2);
      return [
        StringsManager.hourly.tr(),
        StringsManager.daily.tr(),
        StringsManager.weekly.tr(),
        StringsManager.monthly.tr(),
        StringsManager.yearly.tr(),
      ];
    }

    if (endDateTime.difference(startDateTime).inDays < 100) {
      stream.add(2);
      return [
        StringsManager.daily.tr(),
        StringsManager.weekly.tr(),
        StringsManager.monthly.tr(),
        StringsManager.yearly.tr(),
      ];
    }

    if (endDateTime.difference(startDateTime).inDays < 700) {
      stream.add(2);
      return [
        StringsManager.weekly.tr(),
        StringsManager.monthly.tr(),
        StringsManager.yearly.tr(),
      ];
    }

    if (endDateTime.difference(startDateTime).inDays < 2940) {
      stream.add(2);
      return [StringsManager.monthly.tr(), StringsManager.yearly.tr()];
    }
    stream.add(2);
    return [StringsManager.yearly.tr()];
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
