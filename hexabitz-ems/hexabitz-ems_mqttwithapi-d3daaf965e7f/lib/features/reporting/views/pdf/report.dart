import 'package:material_ui/material_ui.dart';

import 'footer.dart';

class Report {
  final ReportInfo info;
  final Footer footer;

  const Report({
    required this.info,
    required this.footer,
  });
}

class ReportInfo {
  final Image logo;
  final String description;
  final String description2;
  final String username;
  final DateTime date;

  const ReportInfo({
    required this.logo,
    required this.description,
    required this.description2,
    required this.username,
    required this.date,
  });
}
