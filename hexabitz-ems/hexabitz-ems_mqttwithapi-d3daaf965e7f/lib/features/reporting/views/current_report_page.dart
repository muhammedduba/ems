import 'dart:convert';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/pdf_viewer/simple_pdf_viewer.dart';
import 'package:ems/core/shared_widgets/simple_custom_loading.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/routes/routes.dart';
import '../../../core/strings_manager/strings_manager.dart';
import '../blocs/report_bloc/report_bloc.dart';
import '../models/report_model.dart';

class CurrentReportPage extends StatefulWidget {
  const CurrentReportPage({Key? key}) : super(key: key);

  @override
  State<CurrentReportPage> createState() => _CurrentReportPageState();
}

class _CurrentReportPageState extends State<CurrentReportPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.current_report.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      body: const CurrentReportView(),
    );
  }
}

class CurrentReportView extends StatefulWidget {
  const CurrentReportView({Key? key}) : super(key: key);
  @override
  State<CurrentReportView> createState() => _CurrentReportViewState();
}

class _CurrentReportViewState extends State<CurrentReportView> {
  TextEditingController titleController = TextEditingController();
  static const defaultPadding = 16.0;
  final int _value = 0;
  //String username = 'Admin';
  //dynamic currentTime = DateFormat.jm().format(DateTime.now());
  DateTime now = DateTime.now();
  late WebViewController _controller;
  List<int> pdfBytes = [];
  bool isBuild = false;

  @override
  void initState() {
    getPdfBytes();
    super.initState();
  }

  @override
  void dispose() {
    SmartDialog.dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reporting = Provider.of<Reporting>(context, listen: false);
    return isBuild
        ? Container(
            //margin: EdgeInsets.all(30),
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                      flex: 1,
                      fit: FlexFit.tight,
                      child: PdfViewer(
                          pdfBytes: Uint8List.fromList(pdfBytes))), //Flexible
                  const Divider(),

                  SizedBox(
                    height: 20.h,
                  ),
                  /* Flexible(
                          flex: 1,
              child:
              */
                  Row(children: [
                    /* SizedBox(
                      //width: 150.h,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        onPressed: () {
                          onWebViewCreated:
                          (WebViewController webViewController) {
                            _controller = webViewController;
                            _loadHtmlFromAssets();
                          };
                        },
                        child: const AutoSizeText(
                          'Save as HTML',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),*/
                    const SizedBox(
                      width: 20,
                    ), //SizedBox

                    SizedBox(
                      //width: 150.h,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith(
                                (states) => Colors.orange /*Colors.red*/)),
                        onPressed: () async {
                          ReportFileModel report =
                              await reporting.savePDF(context);
                          BlocProvider.of<ReportBloc>(context, listen: false)
                              .add(SetReportData(reportFileModel: report));
                          // PdfApi.openFile(pdfFile);
/*                    final date = DateTime.now();

                    final report = Report(
                      footer: const Footer(
                        Info: 'All rights reserved',
                      ),
                      info: ReportInfo(
                        logo: Image.asset("assets/images/eco_build_logo.png"),
                        date: date,
                        description: 'This report was generated by',
                        description2: 'This report was generated in',
                        username: username,
                      ),
                    );

                    final pdfFile = await PdfReportApi.generate2(report);

                    PdfApi.openFile(pdfFile);*/
                        },
                        child:  AutoSizeText(
                          StringsManager.save_as_pdf.tr(),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),

                    SizedBox(
                      //width: 150.h,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        onPressed: () {
                          reporting.removeReport();
                          SmartDialog.showLoading(
                            animationType: SmartAnimationType.scale,
                            builder: (_) => const CustomLoading(type: 1),
                          );
                          Navigator.of(context).pushReplacementNamed(
                              AppRoutes.Current_Report_PAGE);
                        },
                        child:  AutoSizeText(
                          StringsManager.clear_report.tr(),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ), //SizedBox
                    const SizedBox(
                      width: 20,
                    ),
/*                    SizedBox(
                      //width: 150.h,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateColor.resolveWith(
                                (states) => Colors.orange)),
                        onPressed: () {
                          Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                        },
                        child: const AutoSizeText(
                          'Go to Dashboard',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),*/
                  ])
                ]),

            //

            //  ],
          )
        : const LoadingScreen();
    //);
  }

  _loadHtmlFromAssets() async {
    String fileText = await rootBundle.loadString('assets/report.html');
    _controller.loadUrl(Uri.dataFromString(fileText,
            mimeType: 'text/html', encoding: Encoding.getByName('utf-8'))
        .toString());
  }

  Future<void> getPdfBytes() async {
    SmartDialog.showLoading(
      animationType: SmartAnimationType.scale,
      builder: (_) => const CustomLoading(type: 1),
    );
    final reporting = Provider.of<Reporting>(context, listen: false);
    pdfBytes = await reporting.generate(isForJustGenerate: true);
    setState(() {
      SmartDialog.dismiss();
      isBuild = true;
    });
  }
}
