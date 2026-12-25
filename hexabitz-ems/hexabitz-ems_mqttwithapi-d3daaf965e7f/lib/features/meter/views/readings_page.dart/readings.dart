import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/features/meter/bloc/readings_bloc/readings_bloc.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/reading_model.dart';
import 'package:ems/features/meter/widgets/readings_meter_filter.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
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

class ReadingsScreen extends StatefulWidget {
  const ReadingsScreen({Key? key}) : super(key: key);

  @override
  State<ReadingsScreen> createState() => _ReadingsScreenState();
}

class _ReadingsScreenState extends State<ReadingsScreen> {
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.readings.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      body: BlocProvider(
        create: (context) => ReadingBloc()..add(FetchReadingData()),
        child: Builder(
            builder: (context) => BlocBuilder(
                bloc: BlocProvider.of<ReadingBloc>(context),
                builder: (context, state) {
                  if (state is ReadingLoading) {
                    return const LoadingScreen();
                  } else if (state is ReadingLoaded) {
                    if (state.rebuildNUmber == 1) {
                      BlocProvider.of<ReadingBloc>(context)
                          .add(FetchReadingData());
                      return const SizedBox();
                    }
                    return ReadingsView(
                      readings: state.readingsModel!,
                      meters: state.metersModel!,
                    );
                  } else if (state is ReadingLoadError) {
                    return SimpleErrorWidget(
                      type: state.error.errorType,
                      body: state.error.msg,
                      canClose: false,
                      tryAgainFunction: () {
                        BlocProvider.of<ReadingBloc>(context)
                            .add(FetchReadingData());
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

class ReadingsView extends StatefulWidget {
  const ReadingsView({
    required this.readings,
    required this.meters,
  });
  final ReadingsModel readings;
  final MetersModel meters;
  @override
  State<ReadingsView> createState() => _ReadingsViewState();
}

class _ReadingsViewState extends State<ReadingsView> {
  List<ReadingsModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  late final GridDataSource _dataSource;
  int pageIndex = 0;
  int pageCount = 10;
  late int sourceLength;
  bool isGetData = false;

  void getPageCount(int count) {
    setState(() {
      pageCount = count;
    });
  }

  void getPageIndex(int index) {
    pageIndex = index;
  }

  int getsourceLenght(List<ReadingModel> source) {
    return source.length;
  }

  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();

  void switchAndUpdateSource(List<ReadingModel> newSourceData) {
    setState(() {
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
    await StorageService().read('Readings_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 18; i++) {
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
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.readings.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.readings.tr(),
        editRow: () {},
        deleteRow: () {},
        content: Content(),
        resetRow: () {});
    sourceLength = getsourceLenght(widget.readings.result!.reversed.toList());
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
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 5.w),
                      child:  Text(
                        StringsManager.readings.tr(),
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
                    ReadingsMeterFilter(
                      allMeters: widget.meters,
                      allReadings: widget.readings,
                      filterAndUpdate: switchAndUpdateSource,
                      refresh: () {
                        BlocProvider.of<ReadingBloc>(context)
                            .add(RefreshReadingData());
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.0.w, vertical: 15.0.h),
                        child: _buildDataGrid(
                          SfDataGrid(
                            key: _key,
                            allowSorting: true,
                            source: _dataSource,
                            columnWidthMode: ColumnWidthMode.fill,
                            allowColumnsResizing: true,
                            gridLinesVisibility: GridLinesVisibility.both,
                            headerGridLinesVisibility:
                                GridLinesVisibility.vertical,
                            isScrollbarAlwaysShown: true,
                            columns: ReadingModel.getGridColumns(),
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
                          child: widget.readings.result!.isNotEmpty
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
    );
  }
}
