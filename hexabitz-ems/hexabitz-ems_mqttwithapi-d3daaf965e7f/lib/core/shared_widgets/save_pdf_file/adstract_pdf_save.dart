import 'package:flutter/material.dart';

abstract class BaseSavePdf {
  void savePdf(pdfBytes, String fileName, BuildContext context,
      {bool isForDownload = false});
}
