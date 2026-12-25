import 'dart:convert';
import 'dart:html';

import 'package:ems/core/shared_widgets/save_pdf_file/adstract_pdf_save.dart';
import 'package:material_ui/material_ui.dart';

class SavePdfImpl extends BaseSavePdf {
  @override
  void savePdf(pdfBytes, String fileName, BuildContext context,
      {bool isForDownload = false}) {
    AnchorElement(
        href:
            "data:application/octet-stream;charset=utf-16le;base64,${base64.encode(pdfBytes)}")
      ..setAttribute("download", fileName + '.pdf')
      ..click();
  }
}
