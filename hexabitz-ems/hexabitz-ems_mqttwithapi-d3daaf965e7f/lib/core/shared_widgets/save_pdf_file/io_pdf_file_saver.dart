import 'dart:typed_data';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/save_pdf_file/adstract_pdf_save.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/ui_helpers/platform.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SavePdfImpl extends BaseSavePdf {
  @override
  void savePdf(pdfBytes, String fileName, BuildContext context,
      {bool isForDownload = false}) async {
    if (CurrentPlatform.isDesktop()) {
      String name = StringsManager.report.tr() +
          DateTime.now().day.toString() +
          DateTime.now().millisecond.toString();
      final Uri? outputFile = await FilePicker.saveFile(
        dialogTitle: StringsManager.please_select_an_output_file.tr(),
        fileName: '$name.pdf',
        bytes: Uint8List.fromList(List<int>.from(pdfBytes)),
        mimeType: 'application/pdf',
      );
      if (outputFile == null) {
        // User canceled the picker
        return;
      }

      String? path;
      if (Platform.isAndroid ||
          Platform.isIOS ||
          Platform.isLinux ||
          Platform.isWindows) {
        final Directory directory = await getApplicationDocumentsDirectory();
        path = directory.path + '\\ems\\reports\\history';
        if (!Directory(path).existsSync()) {
          await Directory(path).create(recursive: true);
        }
      } else {
        path = await PathProviderPlatform.instance.getApplicationSupportPath();
      }
      if (!isForDownload) {
        final File file1 = File(Platform.isWindows
            ? '$path\\$fileName.pdf'
            : '$path/$fileName.pdf');
        await file1.writeAsBytes(pdfBytes, flush: true);
      }

      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar( SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        duration: Duration(milliseconds: 2000),
        content: Text(StringsManager.pdf_saved_successfully.tr()),
      ));
    } else if (Platform.isAndroid || Platform.isIOS) {
      Directory tempDir = isForDownload
          ? await getTemporaryDirectory()
          : await getApplicationDocumentsDirectory();
      String tempPath = tempDir.path;
      if (!Directory('$tempPath/ems/reports/history').existsSync()) {
        await Directory('$tempPath/ems/reports/history')
            .create(recursive: true);
      }
      String path = '$tempPath/ems/reports/history/report-$fileName.pdf';
      final file = await File(path).create();
      await file.writeAsBytes(pdfBytes);

      await SharePlus.instance.share(ShareParams(files: [XFile(path)]));
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar( SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
          duration: Duration(milliseconds: 2000),
          content: Text(StringsManager.pdf_saved_successfully.tr())));
    }
  }
}
