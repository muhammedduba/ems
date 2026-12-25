part of 'report_bloc.dart';

abstract class ReportState {
  final int rebuildNUmber;
  const ReportState({this.rebuildNUmber = 0});
}

class ReportInitial extends ReportState {}

class ReportLoading extends ReportState {
  ReportLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class ReportLoaded extends ReportState {
  final ReportsModel? reportsModel;

  ReportLoaded({this.reportsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ReportLoadError extends ReportState {
  final BaseError error;

  ReportLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
