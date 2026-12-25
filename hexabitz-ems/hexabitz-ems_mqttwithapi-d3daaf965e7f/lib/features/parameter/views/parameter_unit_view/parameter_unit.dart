import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/parameter/blocs/parameter_unit_bloc/parameter_unit_bloc.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column, Row, Border;

import '../../../../core/strings_manager/strings_manager.dart';
import '../../../adminstration/models/permissions_model.dart';

class ParameterUnitScreen extends StatefulWidget {
  const ParameterUnitScreen({Key? key}) : super(key: key);

  @override
  State<ParameterUnitScreen> createState() => _ParameterUnitScreenState();
}

class _ParameterUnitScreenState extends State<ParameterUnitScreen> {
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.parameter_unit.tr(),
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
        create: (context) => ParameterUnitBloc()..add(FetchParameterUnitData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            bloc: BlocProvider.of<ParameterUnitBloc>(context),
            builder: (context, state) {
              if (state is ParameterUnitLoading) {
                return const LoadingScreen();
              } else if (state is ParameterUnitLoaded) {
                if (state.rebuildNUmber == 1) {
                  BlocProvider.of<ParameterUnitBloc>(context)
                      .add(FetchParameterUnitData());
                  return const SizedBox();
                }
                return ParameterUnitView(
                  parameterUnits: state.parameterUnitsModel!,
                );
              } else if (state is ParameterUnitLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<ParameterUnitBloc>(context)
                        .add(FetchParameterUnitData());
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

class ParameterUnitView extends StatefulWidget {
  const ParameterUnitView({required this.parameterUnits});
  final ParameterUnitsModel parameterUnits;

  @override
  State<ParameterUnitView> createState() => _ParameterUnitViewState();
}

class _ParameterUnitViewState extends State<ParameterUnitView> {
  late final GridDataSource _dataSource;
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();
  List<ParameterUnitModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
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

  void switchAndUpdateSource(List<ParameterUnitModel> newSourceData) {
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

  Future<void> getVisibilityData() async {
    await StorageService().read('Parameter Unit_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 2; i++) {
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.parameterUnits.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.parameter_unit.tr(),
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
                        StringsManager.parameter_unit.tr(),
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
                    // GridToolbar(
                    //   columnPickerColumns:
                    //       ParameterUnitModel.parameterUniteCoulumns,
                    //   newRowColumns: ParameterUnitModel.rowEntry,
                    //   isLabeled: false,
                    //   addToDatabase: () {},
                    //   pageName: 'Parameter Unit',
                    //   getEXL: exportDataGridToExcel,
                    //   searchData:
                    //       ParameterUnitModel.parameterUnitDummyData,
                    //   searchResult: searchList,
                    //   fromGrid: true,
                    //   refreshGrid: switchAndUpdateSource,
                    //   refreshGridColumns: updateColumnsVisibility,
                    // ),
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
                                    columns: ParameterUnitModel.getGridColumns(
                                        visibilityList),
                                    selectionMode: SelectionMode.multiple,
                                    rowsPerPage: pageCount,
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
                          child: widget.parameterUnits.result!.isNotEmpty
                              ? DataGridPager(
                                  _dataSource,
                                  widget.parameterUnits.result!.length,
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
