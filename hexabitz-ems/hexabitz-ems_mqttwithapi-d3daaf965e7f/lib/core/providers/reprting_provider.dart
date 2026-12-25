import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/core/shared_widgets/save_pdf_file/save_pdf_file.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/features/reporting/models/report_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:cross_file/cross_file.dart';

import '../ui_helpers/platform.dart';

class Reporting extends ChangeNotifier {
  final save = SavePdf();
  String _logo = 'assets/images/eco_build_logo2.png';
  String _userName = AppSettings.clientModel?.username ?? "User";
  Map<String, List<int>> chartsBitmap = <String, List<int>>{};
  Map<String, List<int>> chartsBitmapForCurrentPdf = <String, List<int>>{};
  List<int> pdfBytes = [];
  List<int> pdfBytesForCurrentPdf = [];
  bool isGenerated = false;

  Reporting() {
    if (!CurrentPlatform.isWeb()) _initDirectory();
  }
  Future<void> _initDirectory() async {
    final Directory directory = await getApplicationSupportDirectory();
    String path = directory.path + "\\reports";
    if (Directory(path).existsSync()) {
      Directory(path).deleteSync(recursive: true);
    }
  }

  Future<void> addChartToCurrentPdf(
      MapEntry<String, List<int>> chartByte, BuildContext context) async {
    if (chartsBitmapForCurrentPdf.containsKey(chartByte.key)) {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content:
              Text(StringsManager.the_chart_already_exist_in_report.tr())));
      return;
    } else {
      chartsBitmapForCurrentPdf.addAll({chartByte.key: chartByte.value});
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content: Text(
              StringsManager.the_chart_added_to_report_successfully.tr())));
    }
  }

  Future<void> addChart(
      MapEntry<String, List<int>> chartByte, BuildContext context) async {
    if (chartsBitmap.containsKey(chartByte.key)) {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content:
              Text(StringsManager.the_chart_already_exist_in_report.tr())));
      return;
    } else {
      chartsBitmap.addAll({chartByte.key: chartByte.value});
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content: Text(
              StringsManager.the_chart_added_to_report_successfully.tr())));
      isGenerated = false;
    }
  }

  void removeChart(String key) {
    chartsBitmap.remove(key);
  }

  void removeReport() {
    chartsBitmap.clear();
  }

  Future<List<int>> generate({bool isForJustGenerate = false}) async {
    double height = 0;

    final PdfDocument document = PdfDocument();
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.setMargins(10);
    final PdfBitmap bitmap = PdfBitmap(
      await _readImageData(_logo),
    );

    final PdfPage titlePage = document.pages.add();
    height = titlePage.getClientSize().height / 4;
    titlePage.graphics.drawImage(
      bitmap,
      Rect.fromLTWH(40, height, 500, 200),
    );

    height += 20 + 200;
    _addParagraph(
        titlePage,
        ' ${StringsManager.this_report_was_generated_by.tr()} $_userName ',
        Rect.fromLTWH(0, height, titlePage.getClientSize().width, 50),
        true,
        mainTitle: true);
    height += 10 + 50;
    _addParagraph(
        titlePage,
        DateFormat('EEE d MMM - kk:mm:ss').format(DateTime.now()),
        Rect.fromLTWH(20, height, titlePage.getClientSize().width,
            titlePage.getClientSize().height),
        true,
        mainTitle: true);

    final PdfSection section = document.sections!.add();
    if (chartsBitmap.isNotEmpty) {
      PdfPage charts = document.pages.add();
      //Create a footer template and draw a text.
      final PdfPageTemplateElement footerElement =
          PdfPageTemplateElement(const Rect.fromLTWH(0, 0, 515, 50), charts);
      footerElement.graphics.setTransparency(0.6);
      PdfCompositeField(
          text: '${StringsManager.page.tr()} {0} ${StringsManager.of.tr()} {1}',
          fields: <PdfAutomaticField>[
            PdfPageNumberField(brush: PdfBrushes.black),
            PdfPageCountField(brush: PdfBrushes.black)
          ]).draw(footerElement.graphics, const Offset(450, 35));
      section.template.bottom = footerElement;
      double dy = 0;
      List<List<int>> chartsBitmapList = chartsBitmap.values.toList();

      for (int i = 0; i < chartsBitmapList.length; i++) {
        if (((CurrentPlatform.isMobile()) ? i >= 1 : i % 5 == 0) && i != 0) {
          charts = document.pages.add();
          dy = 0;
        }
        final PdfBitmap bitmap = PdfBitmap(chartsBitmapList[i]);
        charts.graphics.drawImage(
          bitmap,
          Rect.fromLTWH(0, dy, charts.getClientSize().width,
              CurrentPlatform.isMobile() ? 600 : 150),
        );
        dy += 160;
      }
      isGenerated = true;
    }
    pdfBytes = await document.save();
    if (!isForJustGenerate) {
      FileSaveHelper.saveTemporarilyAndLaunchFile(
          pdfBytes, "emsTemPdf${DateTime.now().millisecondsSinceEpoch}.pdf");
    }
    // return saveDocument(name: 'ems_report.pdf', pdf: document);
    return pdfBytes;
  }

  Future<List<int>> generateForCurrentPdf(
      {bool isForJustGenerate = false}) async {
    double height = 0;

    final PdfDocument document = PdfDocument();
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.setMargins(10);
    final PdfBitmap bitmap = PdfBitmap(
      await _readImageData(_logo),
    );

    final PdfPage titlePage = document.pages.add();
    height = titlePage.getClientSize().height / 4;
    titlePage.graphics.drawImage(
      bitmap,
      Rect.fromLTWH(40, height, 500, 200),
    );

    height += 20 + 200;
    _addParagraph(
        titlePage,
        ' ${StringsManager.this_report_was_generated_by.tr()} $_userName ',
        Rect.fromLTWH(0, height, titlePage.getClientSize().width, 50),
        true,
        mainTitle: true);
    height += 10 + 50;
    _addParagraph(
        titlePage,
        DateFormat('EEE d MMM - kk:mm:ss').format(DateTime.now()),
        Rect.fromLTWH(20, height, titlePage.getClientSize().width,
            titlePage.getClientSize().height),
        true,
        mainTitle: true);

    final PdfSection section = document.sections!.add();
    if (chartsBitmapForCurrentPdf.isNotEmpty) {
      PdfPage charts = document.pages.add();
      //Create a footer template and draw a text.
      final PdfPageTemplateElement footerElement =
          PdfPageTemplateElement(const Rect.fromLTWH(0, 0, 515, 50), charts);
      footerElement.graphics.setTransparency(0.6);
      PdfCompositeField(
          text: '${StringsManager.page.tr()} {0} ${StringsManager.of.tr()} {1}',
          fields: <PdfAutomaticField>[
            PdfPageNumberField(brush: PdfBrushes.black),
            PdfPageCountField(brush: PdfBrushes.black)
          ]).draw(footerElement.graphics, const Offset(450, 35));
      section.template.bottom = footerElement;
      double dy = 0;
      List<List<int>> chartsBitmapList =
          chartsBitmapForCurrentPdf.values.toList();

      for (int i = 0; i < chartsBitmapList.length; i++) {
        if (((CurrentPlatform.isMobile()) ? i >= 1 : i % 5 == 0) && i != 0) {
          charts = document.pages.add();
          dy = 0;
        }
        final PdfBitmap bitmap = PdfBitmap(chartsBitmapList[i]);
        charts.graphics.drawImage(
          bitmap,
          Rect.fromLTWH(0, dy, charts.getClientSize().width,
              CurrentPlatform.isMobile() ? 600 : 150),
        );
        dy += 160;
      }
    }
    pdfBytesForCurrentPdf = await document.save();
    if (!isForJustGenerate) {
      FileSaveHelper.saveTemporarilyAndLaunchFile(pdfBytesForCurrentPdf,
          "emsTemPdf${DateTime.now().millisecondsSinceEpoch}.pdf");
    }
    // return saveDocument(name: 'ems_report.pdf', pdf: document);
    return pdfBytesForCurrentPdf;
  }

/*  void documentDocument() {
    document.dispose();
  }*/

  Future<File> saveDocument({
    required String name,
    required PdfDocument pdf,
  }) async {
    final bytes = await pdf.save();

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$name');

    await file.writeAsBytes(bytes);

    return file;
  }

  PdfLayoutResult _addParagraph(
      PdfPage page, String text, Rect bounds, bool isTitle,
      {bool mainTitle = false}) {
    return PdfTextElement(
            text: text,
            font:
                // PdfTrueTypeFont(
                //     File('assets/fonts/cairo/static/Cairo-Regular.TTF').readAsBytesSync(),
                //     isTitle
                //         ? mainTitle
                //             ? 24
                //             : 18
                //         : 13,
                //     style: (isTitle && !mainTitle)
                //         ? PdfFontStyle.bold
                //         : PdfFontStyle.regular),
                PdfStandardFont(
                    PdfFontFamily.helvetica,
                    isTitle
                        ? mainTitle
                            ? 24
                            : 18
                        : 13,
                    style: (isTitle && !mainTitle)
                        ? PdfFontStyle.bold
                        : PdfFontStyle.regular),
            format: mainTitle
                ? PdfStringFormat(alignment: PdfTextAlignment.center)
                : PdfStringFormat(alignment: PdfTextAlignment.justify))
        .draw(
            page: page,
            bounds: Rect.fromLTWH(
                bounds.left, bounds.top, bounds.width, bounds.height))!;
  }

  String get getLogo {
    return _logo;
  }

  set setLogo(String logo) {
    _logo = logo;
  }

  String get getUserName {
    return _userName;
  }

  set setUserName(String name) {
    _userName = name;
  }

  Future<List<int>> _readImageData(String name) async {
    final ByteData data = await rootBundle.load(name);
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }

  Future<ReportFileModel> savePDF(BuildContext context) async {
    if (!isGenerated || pdfBytes.isEmpty) {
      await generate(isForJustGenerate: true);
    }
    String fileName = DateFormat('yyyy-MM-dd-kk-mm-ss').format(DateTime.now());
    // fileName = fileName.trim().replaceAll(RegExp(' '), '_');;
    save.savePdf(pdfBytes, fileName, context);

    return ReportFileModel(name: fileName, bytes: pdfBytes);
    // if (CurrentPlatform.isDesktop()) {
    //   String name = 'report' +
    //       DateTime.now().day.toString() +
    //       DateTime.now().millisecond.toString();
    //   String? outputFile = await FilePicker.platform.saveFile(
    //     dialogTitle: 'Please select an output file:',
    //     fileName: name,
    //   );
    //   if (outputFile == null) {
    //     // User canceled the picker
    //     return;
    //   }

    //   String? path;
    //   if (Platform.isAndroid ||
    //       Platform.isIOS ||
    //       Platform.isLinux ||
    //       Platform.isWindows) {
    //     final Directory directory = await getApplicationDocumentsDirectory();
    //     path = directory.path + '\\ems\\reports\\history';
    //     if (!Directory(path).existsSync()) {
    //       await Directory(path).create(recursive: true);
    //     }
    //   } else {
    //     path = await PathProviderPlatform.instance.getApplicationSupportPath();
    //   }
    //   final File file1 = File(
    //       Platform.isWindows ? '$path\\$fileName.pdf' : '$path/$fileName.pdf');
    //   await file1.writeAsBytes(pdfBytes, flush: true);

    //   final File file2 = File('$outputFile.pdf');
    //   await file2.writeAsBytes(pdfBytes, flush: true);
    //   ScaffoldMessenger.of(context).removeCurrentSnackBar();
    //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //     behavior: SnackBarBehavior.floating,
    //     shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.all(Radius.circular(5))),
    //     duration: Duration(milliseconds: 2000),
    //     content: Text('PDF saved successfully.'),
    //   ));
    // } else if (Platform.isAndroid || Platform.isIOS) {
    //   Directory tempDir = await getTemporaryDirectory();
    //   String tempPath = tempDir.path;
    //   String path = '$tempPath/report-$fileName.pdf';
    //   final file = await File(path).create();
    //   await file.writeAsBytes(pdfBytes);
    //   await Share.shareFiles(
    //     [path],
    //     //  mimeTypes: ["image/png"],
    //   );
    // }
  }
}

class FileSaveHelper {
  static const MethodChannel _platformCall = MethodChannel('launchFile');

  ///To save the pdf file in the device
  static Future<void> saveTemporarilyAndLaunchFile(
      List<int> bytes, String fileName) async {
    String? path;
    if (Platform.isAndroid ||
        Platform.isIOS ||
        Platform.isLinux ||
        Platform.isWindows) {
      final Directory directory = await getApplicationSupportDirectory();
      path = directory.path;
    } else {
      path = await PathProviderPlatform.instance.getApplicationSupportPath();
    }
    if (path == null) {
      return;
    }
    path = path + "\\reports";
    if (!Directory(path).existsSync()) {
      await Directory(path).create(recursive: true);
    }
    // Directory(path).deleteSync();
    final File file =
        File(Platform.isWindows ? '$path\\$fileName' : '$path/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    if (Platform.isAndroid || Platform.isIOS) {
      final Map<String, String> argument = <String, String>{
        'file_path': '$path/$fileName'
      };
      try {
        //ignore: unused_local_variable
        final Future<Map<String, String>?> result =
            _platformCall.invokeMethod('viewPdf', argument);
      } catch (e) {
        throw Exception(e);
      }
    } else if (Platform.isWindows) {
      await Process.run('start', <String>['$path\\$fileName'],
          runInShell: true);
    } else if (Platform.isMacOS) {
      await Process.run('open', <String>['$path/$fileName'], runInShell: true);
    } else if (Platform.isLinux) {
      await Process.run('xdg-open', <String>['$path/$fileName'],
          runInShell: true);
    }
  }
}
