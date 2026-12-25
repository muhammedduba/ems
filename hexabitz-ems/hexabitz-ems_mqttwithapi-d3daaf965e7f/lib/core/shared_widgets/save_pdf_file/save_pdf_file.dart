import 'package:material_ui/material_ui.dart';

import 'package:ems/core/shared_widgets/save_pdf_file/stub_pdf_save.dart'
    if (dart.library.io) 'io_pdf_file_saver.dart'
    if (dart.library.html) 'html_pdf_file_saver.dart';

class SavePdf {
  final SavePdfImpl _savePdf;

  SavePdf() : _savePdf = SavePdfImpl();

  void savePdf(pdfBytes, String fileName, BuildContext context,
      {bool isForDownload = false}) {
    _savePdf.savePdf(pdfBytes, fileName, context, isForDownload: isForDownload);
  }
}
