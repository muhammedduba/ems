import 'dart:typed_data';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/data_grid_pager.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/features/reporting/blocs/report_bloc/report_bloc.dart';
import 'package:ems/features/reporting/models/report_history_model.dart';

import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/features/reporting/models/report_model.dart';
import 'package:ems/features/reporting/views/pdf/pdf_api.dart';
import 'package:ems/features/reporting/views/reporting_settings_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_platform_alert/flutter_platform_alert.dart';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import 'package:syncfusion_flutter_core/theme.dart';
import 'package:ems/core/shared_widgets/grid_data_source.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

import '../../../core/routes/routes.dart';
import '../../../core/services/api/api_urls.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/statics/statics.dart';
import '../../../core/strings_manager/strings_manager.dart';
import '../../../core/ui_helpers/platform.dart';
import '../../adminstration/bloc/permission_bloc/permission_bloc.dart';
import '../../adminstration/models/permissions_model.dart';

import 'package:http/http.dart' as http;

import 'package:flutter/foundation.dart' show kIsWeb;

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late String path;
  List<ReportsModel> reportsHistory = [];
  bool isGetData = false;

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.history.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      body: BlocProvider(
        create: (context) => ReportBloc()..add(FetchReportsData()),
        child: Builder(
            builder: (context) => BlocBuilder(
                bloc: BlocProvider.of<ReportBloc>(context),
                buildWhen: (ReportState previos, ReportState current) {
                  return (current.rebuildNUmber == 1 ||
                      (current).rebuildNUmber == 0);
                },
                builder: (context, state) {
                  if (state is ReportLoading) {
                    return const LoadingScreen();
                  } else if (state is ReportLoaded) {
                    if (state.rebuildNUmber == 1) {
                      BlocProvider.of<ReportBloc>(context)
                          .add(FetchReportsData());
                      return const SizedBox();
                    }
                    return HistoryView(reportsHistory: state.reportsModel!);
                  } else if (state is ReportLoadError) {
                    return SimpleErrorWidget(
                      type: state.error.errorType,
                      body: state.error.msg,
                      canClose: false,
                      tryAgainFunction: () {
                        BlocProvider.of<ReportBloc>(context)
                            .add(FetchReportsData());
                      },
                    );
                  }
                  return const SizedBox();
                })),
      ),
      bottomSheet: const CreditFooter(),
    );
  }

  @override
  void initState() {
    //getDirectory();

    super.initState();
  }

  // Future<void> getDirectory() async {
  //   if (CurrentPlatform.isDesktop()) {
  //     directory = await getApplicationDocumentsDirectory();
  //     path = directory.path + '\\ems\\reports\\history';
  //     if (!Directory(path).existsSync()) {
  //       await Directory(path).create(recursive: true);
  //     }
  //     directory = Directory(path);
  //   } else {
  //     directory = await getApplicationDocumentsDirectory();
  //     if (!Directory('${directory.path}/ems/reports/history').existsSync()) {
  //       await Directory('${directory.path}/ems/reports/history')
  //           .create(recursive: true);
  //     }

  //     directory = Directory('${directory.path}/ems/reports/history');
  //   }
  //   List<FileSystemEntity> files = directory.listSync();
  //   for (FileSystemEntity file in files) {
  //     FileStat fi = file.statSync();

  //     String path = file.path.toString();

  //     String title = '';
  //     //get file name
  //     if (CurrentPlatform.isDesktop()) {
  //       title = path.split("\\").last.toString();
  //     } else {
  //       title = path.split("/").last.toString();
  //     }
  //     title = title.replaceAll("%20", ""); //remove %20 characters
  //     title = title.split(".").first;
  //     reportsHistory.add(ReportHistoryModel(
  //         name: title,
  //         date: DateFormat(' EEE d MMM y - kk:mm:ss').format(fi.changed),
  //         path: path));
  //   }
  //   setState(() {
  //     isGetData = true;
  //   });
  // }
}

class HistoryView extends StatefulWidget {
  final ReportsModel reportsHistory;
  const HistoryView({Key? key, required this.reportsHistory}) : super(key: key);
  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  List<ReportHistoryModel> searchList = [];
  List<bool> visibilityList = [];
  List<bool> tempvisibilityList = [];
  late final GridDataSource _dataSource;
  Uint8List? _documentBytes;
  bool _isLoadedPdf = true;

  Content? content;

  final GlobalKey<SfDataGridState> _key = GlobalKey<SfDataGridState>();
  int pageIndex = 0;
  int pageCount = 10;

  void getPageCount(int count) {
    pageCount = count;
  }

  void getPageIndex(int index) {
    pageIndex = index;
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
                  element.contentName == Statics.getRoleName('Reporting')) ??
          Content();
    }
    super.initState();
    _dataSource = GridDataSource(
        dynamicGridData: widget.reportsHistory.result!,
        ctx: context,
        pageName: StringsManager.report_history.tr(),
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
                        StringsManager.history.tr(),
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
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.0.w, vertical: 15.0.h),
                        child: _buildDataGrid(
                          SfDataGrid(
                            key: _key,
                            allowSwiping: true,
                            onSwipeStart: (details) {
                              if (details.swipeDirection ==
                                  DataGridRowSwipeDirection.startToEnd) {
                                details.setSwipeMaxOffset(200);
                              } else if (details.swipeDirection ==
                                  DataGridRowSwipeDirection.endToStart) {
                                details.setSwipeMaxOffset(100);
                              }
                              return true;
                            },
                            startSwipeActionsBuilder: (BuildContext context,
                                DataGridRow row, int rowIndex) {
                              return _isLoadedPdf
                                  ? Container(
                                      color: Colors.green.shade600,
                                      child: Center(
                                          child: TextButton(
                                        onPressed: () {
                                          getPdfBytes(widget
                                              .reportsHistory
                                              .result![rowIndex +
                                                  (pageIndex * pageCount)]
                                              .url);
                                          //   if (CurrentPlatform.isDesktop()) {
                                          //     FileSaveHelper.saveTemporarilyAndLaunchFile(
                                          //         File(widget
                                          //                 .reportsHistory[(rowIndex +
                                          //                     (pageIndex *
                                          //                         pageCount))]
                                          //                 .path)
                                          //             .readAsBytesSync(),
                                          //         "emsTemPdf${DateTime.now().millisecondsSinceEpoch}.pdf");
                                          //   } else {
                                          //     PdfApi.openFile(File(widget
                                          //         .reportsHistory[(rowIndex +
                                          //             (pageIndex * pageCount))]
                                          //         .path));
                                          //   }
                                        },
                                        child: AutoSizeText(
                                          StringsManager.open.tr(),
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20),
                                        ),
                                      )))
                                  : Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 80, vertical: 10),
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                AppColors.primaryColor),
                                      ),
                                    );
                            },
                            endSwipeActionsBuilder: (content?.canDelete ?? true)
                                ? (BuildContext context, DataGridRow row,
                                    int rowIndex) {
                                    return GestureDetector(
                                      onTap: () async {
                                        if (!CurrentPlatform.isWeb()) {
                                          await FlutterPlatformAlert
                                              .playAlertSound();

                                          await FlutterPlatformAlert.showCustomAlert(
                                                  windowTitle: StringsManager.warning.tr(),
                                                  text:
                                                  StringsManager.are_you_sure_you_want_to_delete_this_report.tr(),
                                                  positiveButtonTitle: StringsManager.delete.tr(),
                                                  negativeButtonTitle: StringsManager.cancel.tr(),
                                                  options:
                                                      FlutterPlatformAlertOption(
                                                          additionalWindowTitleOnWindows:
                                                          StringsManager.delete_report.tr(),
                                                          showAsLinksOnWindows:
                                                              false))
                                              .then((value) {
                                            if (value ==
                                                CustomButton.positiveButton) {
                                              BlocProvider.of<ReportBloc>(
                                                      context)
                                                  .add(
                                                DeleteReportData(
                                                    reportId: widget
                                                        .reportsHistory
                                                        .result![rowIndex +
                                                            (pageIndex *
                                                                pageCount)]
                                                        .id),
                                              );
                                            }
                                          });
                                        } else {
                                          AwesomeDialog(
                                            width: 400,
                                            context: context,
                                            animType: AnimType.scale,
                                            dialogType: DialogType.warning,
                                            title: StringsManager.delete_report.tr(),
                                            desc:
                                            StringsManager.are_you_sure_you_want_to_delete_this_report.tr(),
                                            titleTextStyle: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold),
                                            descTextStyle:
                                                TextStyle(fontSize: 18),
                                            btnOkOnPress: () {
                                              BlocProvider.of<ReportBloc>(
                                                      context)
                                                  .add(
                                                DeleteReportData(
                                                    reportId: widget
                                                        .reportsHistory
                                                        .result![rowIndex +
                                                            (pageIndex *
                                                                pageCount)]
                                                        .id),
                                              );
                                            },
                                            btnCancelOnPress: () {},
                                          )..show();
                                        }
                                      },
                                      child: Container(
                                        color: Colors.redAccent,
                                        child: const Center(
                                          child: Icon(Icons.delete),
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                            source: _dataSource,
                            onCellDoubleTap: (e) {
                              print(e.rowColumnIndex.rowIndex +
                                  (pageCount * pageIndex));
                            },
                            columnWidthMode: ColumnWidthMode.fill,
                            allowColumnsResizing: true,
                            gridLinesVisibility: GridLinesVisibility.both,
                            headerGridLinesVisibility:
                                GridLinesVisibility.vertical,
                            isScrollbarAlwaysShown: true,
                            columns: ReportHistoryModel.getGridColumns(),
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
                        child: widget.reportsHistory.result!.isNotEmpty
                            ? DataGridPager(
                                _dataSource,
                                widget.reportsHistory.result!.length,
                                getPageIndex,
                                getPageCount)
                            : const SizedBox(),
                      ),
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

  void getPdfBytes(String url) async {
    _isLoadedPdf = false;
    setState(() {});
    print(ApiUrls.BASE_URL.split("api").first + url.replaceAll("\\", '//'));
    http
        .readBytes(Uri.parse(
            (ApiUrls.BASE_URL.split("api").first + url.replaceAll("\\", '//'))))
        .then((value) {
      _documentBytes = value;
      setState(() {
        _isLoadedPdf = true;
      });
      if (!kIsWeb) {
        Navigator.of(context).pushNamed(AppRoutes.Current_DOWNLOAD_PDF_PAGE,
            arguments: {'documentBytes': _documentBytes});
      }
    });
  }
}
