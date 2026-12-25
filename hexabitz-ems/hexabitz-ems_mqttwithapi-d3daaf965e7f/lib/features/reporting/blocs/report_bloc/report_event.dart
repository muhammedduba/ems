part of 'report_bloc.dart';

abstract class ReportEvent {
  const ReportEvent();
}

class FetchReportsData extends ReportEvent {
  FetchReportsData();
}

class SetReportData extends ReportEvent {
  final ReportFileModel? reportFileModel;
  SetReportData({this.reportFileModel});
}

class DeleteReportData extends ReportEvent {
  final int? reportId;
  DeleteReportData({this.reportId});
}

class RefreshReportPage extends ReportEvent {
  RefreshReportPage();
}
