import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/grid_toolbar.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/meter/bloc/meter_type_bloc/meter_type_bloc.dart';
import 'package:ems/features/meter/views/meter_type_view/widgets/meter_type_row/meter_type_row_overlay.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column, Row, Border;

import '../../../../core/strings_manager/strings_manager.dart';

class MeterTypeScreen extends StatefulWidget {
  const MeterTypeScreen({Key? key}) : super(key: key);

  @override
  State<MeterTypeScreen> createState() => _MeterTypeScreenState();
}

class _MeterTypeScreenState extends State<MeterTypeScreen> {
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.meter_type.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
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
                    return MeterTypeView(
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

class MeterTypeView extends StatefulWidget {
  const MeterTypeView({required this.meterTypes});
  final MeterTypesModel meterTypes;
  @override
  State<MeterTypeView> createState() => _MeterTypeViewState();
}

class _MeterTypeViewState extends State<MeterTypeView> {
  List<MeterTypeModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  late final GridDataSource _dataSource;
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();
  int pageIndex = 0;
  int pageCount = 10;

  void getPageCount(int count) {
    setState(() {
      pageCount = count;
    });
  }

  void getPageIndex(int index) {
    pageIndex = index;
  }

  void refreshMeterTypePage() {
    BlocProvider.of<MeterTypeBloc>(context).add(RefreshMeterTypePage());
  }

  void switchAndUpdateSource(List<MeterTypeModel> newSourceData) {
    setState(() {
      _dataSource.dynamicGridData = newSourceData;
      _dataSource.buildDataGridRows();
      _dataSource.updateDataGridSource();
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

  Future<void> getVisibilityData() async {
    await StorageService().read('Meter Type_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 3; i++) {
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
        print(visibilityList);
      }
    });
  }

  SfDataGridTheme _buildDataGrid(SfDataGrid grid) {
    return SfDataGridTheme(
        data: SfDataGridThemeData(
            brightness: Brightness.light,
            headerHoverColor: Colors.white.withOpacity(0.3),
            headerColor: Colors.blue[300]),
        child: grid);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.meterTypes.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.meter_type.tr(),
        editRow: () {},
        deleteRow: () {},
        content: Content(),
        resetRow: () {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
      child: SizedBox(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4), topRight: Radius.circular(4)),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 3.0.h),
            child: SizedBox(
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 5.w),
                      child:  Text(
                        StringsManager.meter_type.tr(),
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
                      columnPickerColumns: MeterTypeModel.meterTypeColumns,
                      newRowFunction: () {
                        showMeterTypeRowOverlay(context);
                      },
                      pageName: 'Meter Type',
                      getEXL: exportDataGridToExcel,
                      searchData: widget.meterTypes.result!.reversed.toList(),
                      searchResult: searchList,
                      fromGrid: true,
                      refreshGrid: switchAndUpdateSource,
                      refreshGridColumns: updateColumnsVisibility,
                      refreshPageFunction: refreshMeterTypePage,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.0.w, vertical: 15.0.h),
                        child: FutureBuilder(
                            future: getVisibilityData(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.done) {
                                return _buildDataGrid(
                                  SfDataGrid(
                                    key: _key,
                                    columnWidthMode:
                                        Responsive.isMobile(context)
                                            ? ColumnWidthMode.auto
                                            : ColumnWidthMode.fill,
                                    gridLinesVisibility:
                                        GridLinesVisibility.both,
                                    headerGridLinesVisibility:
                                        GridLinesVisibility.both,
                                    source: _dataSource,
                                    columns: MeterTypeModel.getGridColumns(
                                        visibilityList),
                                    selectionMode: SelectionMode.multiple,
                                  ),
                                );
                              } else {
                                return const LoadingScreen();
                              }
                            }),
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
                          child: widget.meterTypes.result!.isNotEmpty
                              ? DataGridPager(
                                  _dataSource,
                                  widget.meterTypes.result!.length,
                                  getPageIndex,
                                  getPageCount)
                              : const SizedBox()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
