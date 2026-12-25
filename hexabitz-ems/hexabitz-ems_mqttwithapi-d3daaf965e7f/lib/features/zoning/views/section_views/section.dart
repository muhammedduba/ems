import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/grid_toolbar.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/statics/statics.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/zoning/blocs/section_bloc/section_bloc.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/views/section_views/widgets/section_row/edit_section_overlay.dart';
import 'package:ems/features/zoning/views/section_views/widgets/section_row/section_overlay.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column, Row, Border;
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../../core/ui_helpers/platform.dart';

class SectionScreen extends StatelessWidget {
  const SectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.section.tr(),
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
        create: (context) => SectionBloc()..add(FetchSectionsData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            bloc: BlocProvider.of<SectionBloc>(context),
            buildWhen: (SectionState previos, SectionState current) {
              return (current.rebuildNUmber == 1 ||
                  (current).rebuildNUmber == 0);
            },
            builder: (context, state) {
              if (state is SectionLoading) {
                return const LoadingScreen();
              } else if (state is SectionLoaded) {
                if (state.rebuildNUmber == 1) {
                  BlocProvider.of<SectionBloc>(context)
                      .add(FetchSectionsData());
                  return const SizedBox();
                }
                return SectionView(
                  sectionsModel: state.sectionsModel!,
                  floorsModel: state.floorsModel!,
                );
              } else if (state is SectionLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<SectionBloc>(context)
                        .add(FetchSectionsData());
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

/// *********************************************************************************************************************/

class SectionView extends StatefulWidget {
  final FloorsModel floorsModel;
  final SectionsModel sectionsModel;
  const SectionView(
      {Key? key, required this.floorsModel, required this.sectionsModel})
      : super(key: key);

  @override
  State<SectionView> createState() => _SectionViewState();
}

class _SectionViewState extends State<SectionView> {
  late final GridDataSource _dataSource;
  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();
  List<SectionModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  bool isGetData = false;
  int pageIndex = 0;
  int pageCount = 10;

  Content? content;
  void editRow(int rowIndex) {
    showEditSectionRowOverlay(context, widget.floorsModel,
        widget.sectionsModel.result!.reversed.toList()[rowIndex]);
  }

  void deleteRow(int rowIndex) async {
    if (!CurrentPlatform.isWeb()) {
      await FlutterPlatformAlert.playAlertSound();

      await FlutterPlatformAlert.showCustomAlert(
              windowTitle: StringsManager.warning.tr(),
              text: StringsManager.are_you_sure_you_want_to_delete_this_section.tr(),
              positiveButtonTitle: StringsManager.delete.tr(),
              negativeButtonTitle: StringsManager.cancel.tr(),
              options: FlutterPlatformAlertOption(
                  additionalWindowTitleOnWindows: StringsManager.delete_section.tr(),
                  showAsLinksOnWindows: false))
          .then((value) {
        if (value == CustomButton.positiveButton) {
          BlocProvider.of<SectionBloc>(context).add(DeleteSectionData(
              sectionModelId:
                  widget.sectionsModel.result!.reversed.toList()[rowIndex].id));
        }
      });
    } else {
      AwesomeDialog(
        width: 400,
        context: context,
        animType: AnimType.scale,
        dialogType: DialogType.warning,
        title: StringsManager.delete_section.tr(),
        desc: StringsManager.are_you_sure_you_want_to_delete_this_section.tr(),
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        descTextStyle: TextStyle(fontSize: 18),
        btnOkOnPress: () {
          BlocProvider.of<SectionBloc>(context).add(DeleteSectionData(
              sectionModelId:
                  widget.sectionsModel.result!.reversed.toList()[rowIndex].id));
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

  void refreshSectionPage() {
    BlocProvider.of<SectionBloc>(context).add(RefreshSectionPage());
  }

  void switchAndUpdateSource(List<SectionModel> newSourceData) {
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
    await StorageService().read('Section_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 6; i++) {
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
                  element.contentName == Statics.getRoleName('Section')) ??
          Content();
    }
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.sectionsModel.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.section.tr(),
        editRow: editRow,
        deleteRow: deleteRow,
        content: content,
        resetRow: () {});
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
                      decoration: const BoxDecoration(color: Colors.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 8.h, horizontal: 5.w),
                            child:  Text(
                              StringsManager.section.tr(),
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
                            columnPickerColumns: SectionModel.sectionColumns,
                            newRowFunction: () {
                              showSectionRowOverlay(
                                  context, widget.floorsModel);
                            },
                            pageName: 'Section',
                            getEXL: exportDataGridToExcel,
                            searchData: widget.sectionsModel.result!.reversed
                                    .toList() ??
                                [],
                            searchResult: searchList,
                            fromGrid: true,
                            refreshGrid: switchAndUpdateSource,
                            refreshGridColumns: updateColumnsVisibility,
                            refreshPageFunction: refreshSectionPage,
                          ),
                          Expanded(
                            child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.0.w, vertical: 15.0.h),
                                child: _buildDataGrid(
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
                                    columns: SectionModel.getGridColumns(
                                        visibilityList),
                                    selectionMode: SelectionMode.multiple,
                                    rowsPerPage: pageCount,
                                  ),
                                )),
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
                                child: widget.sectionsModel.result!.isNotEmpty
                                    ? DataGridPager(
                                        _dataSource,
                                        widget.sectionsModel.result!.length,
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
          )
        : const LoadingScreen();
  }
}
