part of 'analysis_bloc.dart';

abstract class AnalysisEvent {
  const AnalysisEvent();
}

class FetchAnalysisData extends AnalysisEvent {
  FetchAnalysisData();
}

class FetchMultipleMeterReportData extends AnalysisEvent {
  MultiDateRequestModel multipleMeterReport;
  FetchMultipleMeterReportData({required this.multipleMeterReport});
}

class FetchMultiDateConsumptionData extends AnalysisEvent {
  MultiDateConsumptionModel multiDateConsumptionModel;
  FetchMultiDateConsumptionData({required this.multiDateConsumptionModel});
}

class FetchParameterReportData extends AnalysisEvent {
  ParameterReportModel parameterReportModel;
  FetchParameterReportData({required this.parameterReportModel});
}
