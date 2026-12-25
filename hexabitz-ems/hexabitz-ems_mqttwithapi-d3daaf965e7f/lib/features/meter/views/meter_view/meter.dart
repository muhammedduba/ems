import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/statics/statics.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/meter/bloc/meter_bloc/meter_bloc.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/views/meter_view/widgets/meter_row/edit_meter_row_overlay.dart';
import 'package:ems/features/meter/views/meter_view/widgets/meter_row/meter_row_overlay.dart';
import 'package:ems/features/meter/widgets/tag_filter.dart';
import 'package:ems/features/parameter/models/parameter_group_model.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:ems/features/zoning/models/common_location_model/common_location_model.dart';
import 'package:ems/features/zoning/models/db_model/db_model.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column, Row, Border;
import '../../../../core/shared_widgets/grid_toolbar.dart';
import '../../../../core/strings_manager/strings_manager.dart';
import '../../../../core/ui_helpers/platform.dart';

class MeterScreen extends StatefulWidget {
  const MeterScreen({Key? key}) : super(key: key);

  @override
  State<MeterScreen> createState() => _MeterScreenState();
}

class _MeterScreenState extends State<MeterScreen> {
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.meter.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      body: BlocProvider(
        create: (context) => MeterBloc()..add(FetchMeterData()),
        child: Builder(
            builder: (context) => BlocBuilder(
                bloc: BlocProvider.of<MeterBloc>(context),
                buildWhen: (MeterState previos, MeterState current) {
                  return (current.rebuildNUmber == 1 ||
                      (current).rebuildNUmber == 0);
                },
                builder: (context, state) {
                  if (state is MeterLoading) {
                    return const LoadingScreen();
                  } else if (state is MeterLoaded) {
                    if (state.rebuildNUmber == 1) {
                      BlocProvider.of<MeterBloc>(context).add(FetchMeterData());
                      return const SizedBox();
                    }
                    return MeterView(
                      meters: state.meters!,
                      notParentMeters: state.notParentMeters!,
                      apartments: state.apartments!,
                      buildings: state.buildings!,
                      commonLocations: state.commonLocations!,
                      dBs: state.dBs!,
                      parameterGroups: state.parameterGroups!,
                      tags: state.tags!,
                      interfaces: state.interfacesModel!,
                      meterTypes: state.meterTypesModel!,
                    );
                  } else if (state is MeterLoadError) {
                    return SimpleErrorWidget(
                      type: state.error.errorType,
                      body: state.error.msg,
                      canClose: false,
                      tryAgainFunction: () {
                        BlocProvider.of<MeterBloc>(context)
                            .add(FetchMeterData());
                      },
                    );
                  }
                  return const SizedBox();
                })),
      ),
      bottomSheet: const CreditFooter(),
    );
  }
}

class MeterView extends StatefulWidget {
  const MeterView({
    required this.meters,
    required this.notParentMeters,
    required this.apartments,
    required this.buildings,
    required this.commonLocations,
    required this.tags,
    required this.dBs,
    required this.parameterGroups,
    required this.interfaces,
    required this.meterTypes,
  });
  final MetersModel meters;
  final MetersModel notParentMeters;
  final BuildingsModel buildings;
  final CommonLocationsModel commonLocations;
  final ApartmentsModel apartments;
  final TagsModel tags;
  final DBsModel dBs;
  final ParameterGroupsModel parameterGroups;
  final InterfacesModel interfaces;
  final MeterTypesModel meterTypes;
  @override
  State<MeterView> createState() => _MeterViewState();
}

class _MeterViewState extends State<MeterView> {
  List<MeterModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  late final GridDataSource _dataSource;
  bool isGetData = false;
  bool showPagingController = true;
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();
  int pageIndex = 0;
  int pageCount = 10;
  late int sourceLength;

  Content? content;
  void editRow(int rowIndex) {
    showEditMeterRowOverlay(
        context,
        widget.meters,
        widget.notParentMeters,
        widget.buildings,
        widget.commonLocations,
        widget.apartments,
        widget.tags,
        widget.dBs,
        widget.parameterGroups,
        widget.interfaces,
        widget.meterTypes,
        widget.meters.result!.reversed.toList()[rowIndex]);
  }

  void deleteRow(int rowIndex) async {
    if (!CurrentPlatform.isWeb()) {
      await FlutterPlatformAlert.playAlertSound();

      await FlutterPlatformAlert.showCustomAlert(
        windowTitle: StringsManager.warning.tr(),
        text: StringsManager.are_you_sure_you_want_to_delete_this_meter.tr(),
        positiveButtonTitle: StringsManager.delete.tr(),
        negativeButtonTitle: StringsManager.cancel.tr(),
        options: FlutterPlatformAlertOption(
            additionalWindowTitleOnWindows: StringsManager.delete_meter.tr(),
            showAsLinksOnWindows: false),
      ).then(
        (value) {
          if (value == CustomButton.positiveButton) {
            BlocProvider.of<MeterBloc>(context).add(
              DeleteMeterData(
                  meterId:
                      widget.meters.result!.reversed.toList()[rowIndex].id),
            );
          }
        },
      );
    } else {
      AwesomeDialog(
        width: 400,
        context: context,
        animType: AnimType.scale,
        dialogType: DialogType.warning,
        title: StringsManager.delete_meter.tr(),
        desc: StringsManager.are_you_sure_you_want_to_delete_this_meter.tr(),
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        descTextStyle: TextStyle(fontSize: 18),
        btnOkOnPress: () {
          BlocProvider.of<MeterBloc>(context).add(
            DeleteMeterData(
                meterId: widget.meters.result!.reversed.toList()[rowIndex].id),
          );
        },
        btnCancelOnPress: () {},
      )..show();
    }
  }

  void getPageCount(int count) {
    setState(() {
      pageCount = count;
    });
  }

  void getPageIndex(int index) {
    pageIndex = index;
  }

  void refreshMeterPage() {
    BlocProvider.of<MeterBloc>(context).add(RefreshMeterPage());
  }

  int getsourceLenght(List<MeterModel> source) {
    return source.length;
  }

  void switchAndUpdateSource(List<MeterModel> newSourceData) {
    setState(() {
      if (newSourceData.isEmpty) {
        showPagingController = false;
      } else {
        showPagingController = true;
      }
      _dataSource.dynamicGridData = newSourceData;
      _dataSource.buildDataGridRows();
      _dataSource.updateDataGridSource();
      sourceLength = getsourceLenght(newSourceData);
    });
  }

  void updateColumnsVisibility(List<bool> newVisibilityList) {
    setState(() {
      visibilityList = newVisibilityList;
      _dataSource.updateDataGridSource();
    });
  }

  Future<List<int>> exportDataGridToExcel() async {
    final Workbook workbook = _key.currentState!
        .exportToExcelWorkbook(excludeColumns: ['buttonColumn']);
    final Worksheet sheet = workbook.worksheets[0];
    final Style style = workbook.styles.add('Style1');
    style.fontSize = 14;
    style.vAlign = VAlignType.center;
    style.hAlign = HAlignType.center;
    final Style titleStyle = workbook.styles.add('Style2');
    titleStyle.bold = true;
    titleStyle.fontSize = 18;
    titleStyle.vAlign = VAlignType.center;
    titleStyle.hAlign = HAlignType.center;
    sheet.getRangeByIndex(1, 1, 1, sheet.columns.count).cellStyle = titleStyle;
    sheet
        .getRangeByIndex(2, 1, sheet.rows.count, sheet.columns.count)
        .cellStyle = style;
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    return bytes;
  }

  SfDataGridTheme _buildDataGrid(SfDataGrid grid) {
    return SfDataGridTheme(
        data: SfDataGridThemeData(
            brightness: Brightness.light,
            headerHoverColor: Colors.white.withOpacity(0.3),
            headerColor: Colors.blue[300]),
        child: grid);
  }

  Future<void> getVisibilityData() async {
    await StorageService().read('Meter_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 14; i++) {
          tempvisibilityList.add(true);
        }
        visibilityList = tempvisibilityList;
      } else {
        List<String> temp = [];
        for (var i = 0; i < value.length; i++) {
          temp.add(value[i].toString());
        }
        visibilityList = temp.map((e) {
          if (e == 'true') {
            return true;
          } else {
            return false;
          }
        }).toList();
      }
      setState(() {
        isGetData = true;
      });
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    if (widget.meters.result!.isEmpty) {
      showPagingController = false;
    }
    getVisibilityData();
    if (AppSettings.userType == 1) {
      content = Content.full();
    } else {
      content = (BlocProvider.of<PermissionBloc>(context)
                  .rolesModelBloc
                  ?.result
                  ?.firstWhere(
                      (element) => element.roleId == AppSettings.userType))
              ?.contents
              ?.firstWhere((element) =>
                  element.contentName == Statics.getRoleName('Meter')) ??
          Content();
    }
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.meters.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.meter.tr(),
        editRow: editRow,
        deleteRow: deleteRow,
        content: content,
        resetRow: () {});
    sourceLength = getsourceLenght(widget.meters.result!.reversed.toList());
  }

  @override
  Widget build(BuildContext context) {
    return isGetData
        ? Padding(
            padding: EdgeInsets.only(
                bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
            child: SizedBox(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4),
                      topRight: Radius.circular(4)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 3.0.h),
                  child: SizedBox(
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(color: Colors.black12),
                            left: BorderSide(color: Colors.black12),
                            right: BorderSide(color: Colors.black12),
                          )),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 8.h, horizontal: 5.w),
                            child:  Text(
                              StringsManager.meter.tr(),
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20.0),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                            child: const Divider(color: Colors.black26),
                          ),
                          GridToolbar(
                            searchData: widget.meters.result!.reversed.toList(),
                            searchResult: searchList,
                            pageName: 'Meter',
                            columnPickerColumns: MeterModel.meterColumns,
                            newRowFunction: () {
                              showMeterRowOverlay(
                                  context,
                                  widget.meters,
                                  widget.notParentMeters,
                                  widget.buildings,
                                  widget.commonLocations,
                                  widget.apartments,
                                  widget.tags,
                                  widget.dBs,
                                  widget.parameterGroups,
                                  widget.interfaces,
                                  widget.meterTypes);
                            },
                            getEXL: exportDataGridToExcel,
                            refreshGrid: switchAndUpdateSource,
                            refreshGridColumns: updateColumnsVisibility,
                            refreshPageFunction: refreshMeterPage,
                            fromGrid: true,
                          ),
                          TagFilter(
                            tags: widget.tags,
                            apartments: widget.apartments,
                            allMeters: widget.meters,
                            filterAndUpdate: switchAndUpdateSource,
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.0.w, vertical: 15.0.h),
                              child: _buildDataGrid(
                                SfDataGrid(
                                  key: _key,
                                  source: _dataSource,
                                  columnWidthMode: ColumnWidthMode.auto,
                                  allowColumnsResizing: true,
                                  gridLinesVisibility: GridLinesVisibility.both,
                                  headerGridLinesVisibility:
                                      GridLinesVisibility.vertical,
                                  isScrollbarAlwaysShown: true,
                                  columns:
                                      MeterModel.getGridColumns(visibilityList),
                                  selectionMode: SelectionMode.multiple,
                                  rowsPerPage: pageCount,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 50.h,
                            child: DecoratedBox(
                                decoration: BoxDecoration(
                                    color: Colors.blue[50],
                                    border: const Border(
                                      bottom: BorderSide(color: Colors.black12),
                                      left: BorderSide(color: Colors.black12),
                                      right: BorderSide(color: Colors.black12),
                                    )),
                                child: showPagingController
                                    ? DataGridPager(_dataSource, sourceLength,
                                        getPageIndex, getPageCount)
                                    : const SizedBox()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        : const LoadingScreen();
  }
}
