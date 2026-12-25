import 'dart:convert';
import 'dart:typed_data';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/pdf_viewer/simple_pdf_viewer.dart';
import 'package:ems/core/shared_widgets/simple_custom_loading.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/routes/routes.dart';
import '../../../core/shared_widgets/save_pdf_file/save_pdf_file.dart';
import '../../../core/strings_manager/strings_manager.dart';
import '../blocs/report_bloc/report_bloc.dart';
import '../models/report_model.dart';

class CurrentDownloadReportPage extends StatefulWidget {
  final Uint8List documentBytes;
  const CurrentDownloadReportPage({Key? key, required this.documentBytes})
      : super(key: key);

  @override
  State<CurrentDownloadReportPage> createState() =>
      _CurrentReportDownloadPageState();
}

class _CurrentReportDownloadPageState extends State<CurrentDownloadReportPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.report.tr(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      body: CurrentReportView(documentBytes: widget.documentBytes),
    );
  }
}

class CurrentReportView extends StatefulWidget {
  final Uint8List documentBytes;
  const CurrentReportView({Key? key, required this.documentBytes})
      : super(key: key);
  @override
  State<CurrentReportView> createState() => _CurrentReportViewState();
}

class _CurrentReportViewState extends State<CurrentReportView> {
  TextEditingController titleController = TextEditingController();
  //dynamic currentTime = DateFormat.jm().format(DateTime.now());
  late WebViewController _controller;
  final save = SavePdf();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    SmartDialog.dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      //margin: EdgeInsets.all(30),
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
                flex: 1,
                fit: FlexFit.tight,
                child: PdfViewer(pdfBytes: widget.documentBytes)), //Flexible
            const Divider(),

            SizedBox(
              height: 20.h,
            ),
            Row(children: [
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
/*                          ReportFileModel report =
                              await reporting.savePDF(context);
                          BlocProvider.of<ReportBloc>(context, listen: false)
                              .add(SetReportData(reportFileModel: report));*/

                    String fileName = DateFormat('yyyy-MM-dd-kk-mm-ss')
                        .format(DateTime.now());
                    save.savePdf(widget.documentBytes, fileName, context,
                        isForDownload: true);
                  },
                  child:  AutoSizeText(
                    StringsManager.download.tr(),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ), //SizedBox
              const SizedBox(
                width: 20,
              ),
            ])
          ]),

      //

      //  ],
    );
    //);
  }

  _loadHtmlFromAssets() async {
    String fileText = await rootBundle.loadString('assets/report.html');
    _controller.loadUrl(Uri.dataFromString(fileText,
            mimeType: 'text/html', encoding: Encoding.getByName('utf-8'))
        .toString());
  }
}
