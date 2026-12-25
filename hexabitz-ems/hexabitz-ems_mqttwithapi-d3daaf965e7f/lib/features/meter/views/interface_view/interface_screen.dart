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
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/meter/bloc/interface_bloc/interface_bloc.dart';
import 'package:ems/features/meter/models/interface_model.dart';
import 'package:ems/features/meter/views/interface_view/widgets/default_ip_button.dart';
import 'package:ems/features/meter/views/interface_view/widgets/interface_row/edit_interface_row.dart';
import 'package:ems/features/meter/views/interface_view/widgets/interface_row/interface_row_overlay.dart';
import 'package:ems/features/zoning/models/building_model/building_model.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_datagrid_export/export.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' hide Column, Row, Border;

import '../../../../core/strings_manager/strings_manager.dart';
import '../../../../core/ui_helpers/platform.dart';

class InterfaceScreen extends StatelessWidget {
  const InterfaceScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.interface.tr(),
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
        create: (context) => InterfaceBloc()..add(FetchInterfaceData()),
        child: Builder(
            builder: (context) => BlocBuilder(
                bloc: BlocProvider.of<InterfaceBloc>(context),
                buildWhen: (InterfaceState previos, InterfaceState current) {
                  return (current.rebuildNUmber == 1 ||
                      (current).rebuildNUmber == 0);
                },
                builder: (context, state) {
                  if (state is InterfaceLoading) {
                    return const LoadingScreen();
                  } else if (state is InterfaceLoaded) {
                    if (state.rebuildNUmber == 1) {
                      BlocProvider.of<InterfaceBloc>(context)
                          .add(FetchInterfaceData());
                      return const SizedBox();
                    }
                    return InterfaceView(
                      interfaces: state.interfaces!,
                      buildings: state.buildings!,
                    );
                  } else if (state is InterfaceLoadError) {
                    return SimpleErrorWidget(
                      type: state.error.errorType,
                      body: state.error.msg,
                      canClose: false,
                      tryAgainFunction: () {
                        BlocProvider.of<InterfaceBloc>(context)
                            .add(FetchInterfaceData());
                      },
                    );
                  }
                  return const SizedBox();
                })),
      ),
    );
  }
}

class InterfaceView extends StatefulWidget {
  const InterfaceView({required this.interfaces, required this.buildings});
  final InterfacesModel interfaces;
  final BuildingsModel buildings;
  @override
  State<InterfaceView> createState() => _InterfaceViewState();
}

class _InterfaceViewState extends State<InterfaceView> {
  List<InterfaceModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  late final GridDataSource _dataSource;
  final GlobalKey<SfDataGridState> _interfaceGridkey =
      GlobalKey<SfDataGridState>();
  bool isGetData = false;
  int pageIndex = 0;
  int pageCount = 10;

  Content? content;

  void editRow(int rowIndex) {
    showEditInterfaceRowOverlay(context, widget.buildings,
        widget.interfaces.result!.reversed.toList()[rowIndex]);
  }

  void deleteRow(int rowIndex) async {
    if (!CurrentPlatform.isWeb()) {
      await FlutterPlatformAlert.playAlertSound();

      await FlutterPlatformAlert.showCustomAlert(
              windowTitle:  StringsManager.warning.tr(),
              text:  StringsManager.are_you_sure_you_want_to_delete_this_interface.tr(),
              positiveButtonTitle:  StringsManager.delete.tr(),
              negativeButtonTitle:  StringsManager.cancel.tr(),
              options: FlutterPlatformAlertOption(
                  additionalWindowTitleOnWindows:  StringsManager.delete_interface.tr(),
                  showAsLinksOnWindows: false))
          .then((value) {
        if (value == CustomButton.positiveButton) {
          BlocProvider.of<InterfaceBloc>(context).add(DeleteInterfaceData(
              interfaceId:
                  widget.interfaces.result!.reversed.toList()[rowIndex].id));
        }
      });
    } else {
      AwesomeDialog(
        width: 400,
        context: context,
        animType: AnimType.scale,
        dialogType: DialogType.warning,
        title: StringsManager.delete_interface.tr(),
        desc:  StringsManager.are_you_sure_you_want_to_delete_this_interface.tr(),
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        descTextStyle: TextStyle(fontSize: 18),
        btnOkOnPress: () {
          BlocProvider.of<InterfaceBloc>(context).add(DeleteInterfaceData(
              interfaceId:
                  widget.interfaces.result!.reversed.toList()[rowIndex].id));
        },
        btnCancelOnPress: () {},
      )..show();
    }
  }

  void resetRow(int rowIndex) async {
    await FlutterPlatformAlert.playAlertSound();

    await FlutterPlatformAlert.showCustomAlert(
            windowTitle: StringsManager.warning.tr(),
            text: StringsManager.are_you_sure_you_want_to_reset_this_interface.tr(),
            positiveButtonTitle: StringsManager.reset.tr(),
            negativeButtonTitle: StringsManager.cancel.tr(),
            options: FlutterPlatformAlertOption(
                additionalWindowTitleOnWindows: StringsManager.reset_interface.tr(),
                showAsLinksOnWindows: false))
        .then((value) {
      if (value == CustomButton.positiveButton) {
        BlocProvider.of<InterfaceBloc>(context).add(ResetInterfaceData(
            interfaceId:
                widget.interfaces.result!.reversed.toList()[rowIndex].id));
      }
    });
  }

  void getPageCount(int count) {
    setState(() {
      pageCount = count;
    });
  }

  void getPageIndex(int index) {
    pageIndex = index;
  }

  void refreshInterfacePage() {
    BlocProvider.of<InterfaceBloc>(context).add(RefreshInterfacePage());
  }

  void switchAndUpdateSource(List<InterfaceModel> newSourceData) {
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
    final Workbook workbook = _interfaceGridkey.currentState!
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
    await StorageService().read('Interface_visibility_List').then((value) {
      if (value == null) {
        tempvisibilityList.clear();
        for (var i = 0; i < 13; i++) {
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
                  element.contentName == Statics.getRoleName('Interface')) ??
          Content();
    }
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.interfaces.result!.reversed.toList(),
        ctx: context,
        pageName: StringsManager.interface.tr(),
        editRow: editRow,
        deleteRow: deleteRow,
        content: content,
        resetRow: resetRow);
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                 Text(
                                  StringsManager.interface.tr(),
                                  style: TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20.0),
                                ),
                                DefaultIpButton(viewContext: context)
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                            child: const Divider(color: Colors.black26),
                          ),
                          GridToolbar(
                            columnPickerColumns:
                                InterfaceModel.interfaceColumns,
                            newRowFunction: () {
                              showInterfaceRowOverlay(
                                  context, widget.buildings);
                            },
                            pageName: 'Interface',
                            getEXL: exportDataGridToExcel,
                            searchData:
                                widget.interfaces.result!.reversed.toList(),
                            searchResult: searchList,
                            fromGrid: true,
                            refreshGrid: switchAndUpdateSource,
                            refreshGridColumns: updateColumnsVisibility,
                            refreshPageFunction: refreshInterfacePage,
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.0.w, vertical: 15.0.h),
                              child: _buildDataGrid(
                                SfDataGrid(
                                  key: _interfaceGridkey,
                                  columnWidthMode: ColumnWidthMode.auto,
                                  gridLinesVisibility: GridLinesVisibility.both,
                                  headerGridLinesVisibility:
                                      GridLinesVisibility.both,
                                  source: _dataSource,
                                  columns: InterfaceModel.getGridColumns(
                                      visibilityList),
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
                                  ),
                                ),
                                child: widget.interfaces.result!.isNotEmpty
                                    ? DataGridPager(
                                        _dataSource,
                                        widget.interfaces.result!.length,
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
