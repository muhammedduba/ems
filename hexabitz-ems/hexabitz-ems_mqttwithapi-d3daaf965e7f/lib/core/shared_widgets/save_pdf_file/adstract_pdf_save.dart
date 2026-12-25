import 'package:material_ui/material_ui.dart';

abstract class BaseSavePdf {
  void savePdf(pdfBytes, String fileName, BuildContext context,
      {bool isForDownload = false});
}
