import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/analysis/models/analysis_model.dart';
import 'package:ems/features/analysis/models/multi_date_consumption_model.dart';
import 'package:ems/features/analysis/models/multiple_meter_report_model.dart';
import 'package:ems/features/analysis/models/parameter_report_model.dart';
import 'package:ems/features/analysis/repositories/analysis_services.dart';

part 'analysis_event.dart';
part 'analysis_state.dart';

class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState> {
  AnalysisBloc() : super(AnalysisInitial()) {
    //regain
    /// rebuildNUmber
    /// == 0 for FetchAnalysisData
    /// == 1 for FetchMultipleMeterReportData
    /// == 2 for FetchMultiDateConsumptionData
    /// == 3 for FetchParameterReportData
    //endRegain
    on<FetchAnalysisData>((event, emit) async {
      emit(AnalysisLoading(rebuildNUmber: 0));

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AnalysisServices.getAnalysisData(),
            name: AnalysisServices.getAnalysisDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AnalysisLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        AnalysisModel analysisModel = AnalysisModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == AnalysisServices.getAnalysisDataName)
                .finalResult
                .responseData
                ?.data);
        emit(AnalysisLoaded(analysisModel: analysisModel, rebuildNUmber: 0));
      }
    });

    on<FetchMultipleMeterReportData>((event, emit) async {
      emit(AnalysisLoading(rebuildNUmber: 1));

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AnalysisServices.getMultipleMeterReportData(
                multipleMeterReport: event.multipleMeterReport),
            name: AnalysisServices.getMultipleMeterReportDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AnalysisLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 1));
      } else {
        MultipleMeterReport result = MultipleMeterReport.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    AnalysisServices.getMultipleMeterReportDataName)
                .finalResult
                .responseData
                ?.data);
        emit(AnalysisLoaded(multipleMeterReport: result, rebuildNUmber: 1));
      }
    });

    on<FetchMultiDateConsumptionData>((event, emit) async {
      emit(AnalysisLoading(rebuildNUmber: 2));

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AnalysisServices.getMultiDateConsumptionData(
                multiDateConsumptionModel: event.multiDateConsumptionModel),
            name: AnalysisServices.getMultiDateConsumptionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AnalysisLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        MultiDateConsumptionModel result = MultiDateConsumptionModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    AnalysisServices.getMultiDateConsumptionDataName)
                .finalResult
                .responseData
                ?.data);
        emit(AnalysisLoaded(
            multiDateConsumptionModel: result, rebuildNUmber: 2));
      }
    });

    on<FetchParameterReportData>((event, emit) async {
      emit(AnalysisLoading(rebuildNUmber: 3));

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: AnalysisServices.getParameterReportData(
                parameterReportModel: event.parameterReportModel),
            name: AnalysisServices.getParameterReportDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(AnalysisLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 3));
      } else {
        ParameterReportModel result = ParameterReportModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == AnalysisServices.getParameterReportDataName)
                .finalResult
                .responseData
                ?.data);
        emit(AnalysisLoaded(parameterReportModel: result, rebuildNUmber: 3));
      }
    });
  }
}
