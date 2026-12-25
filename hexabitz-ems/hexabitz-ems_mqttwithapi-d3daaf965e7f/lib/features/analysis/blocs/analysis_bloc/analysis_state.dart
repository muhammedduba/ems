part of 'analysis_bloc.dart';

abstract class AnalysisState {
  final int rebuildNUmber;
  const AnalysisState({this.rebuildNUmber = 0});
}

class AnalysisInitial extends AnalysisState {}

class AnalysisLoading extends AnalysisState {
  AnalysisLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class AnalysisLoaded extends AnalysisState {
  final AnalysisModel? analysisModel;
  final MultipleMeterReport? multipleMeterReport;
  final MultiDateConsumptionModel? multiDateConsumptionModel;
  final ParameterReportModel? parameterReportModel;

  AnalysisLoaded(
      {this.multipleMeterReport,
      this.multiDateConsumptionModel,
      this.parameterReportModel,
      this.analysisModel,
      int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class AnalysisLoadError extends AnalysisState {
  final BaseError error;

  AnalysisLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
