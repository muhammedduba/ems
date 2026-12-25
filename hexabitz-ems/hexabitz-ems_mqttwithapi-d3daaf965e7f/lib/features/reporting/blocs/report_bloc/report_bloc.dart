import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';

import '../../models/report_model.dart';
import '../../repositories/report_services.dart';

part './report_event.dart';
part './report_state.dart';

class ReportBloc extends Bloc<ReportEvent, ReportState> {
  ReportBloc() : super(ReportInitial()) {
    on<FetchReportsData>((event, emit) async {
      emit(ReportLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ReportServices.getAllCurrentUserReportData(),
            name: ReportServices.getAllCurrentUserReportDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ReportLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        ReportsModel apartmentsModel = ReportsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ReportServices.getAllCurrentUserReportDataName)
                .finalResult
                .responseData
                ?.data);
        emit(ReportLoaded(reportsModel: apartmentsModel, rebuildNUmber: 0));
      }
    });

    on<SetReportData>((event, emit) async {
      emit(ReportLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ReportServices.setReportData(
                reportFileModel: event.reportFileModel),
            name: ReportServices.setReportDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ReportLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        ReportModel apartmentModel = ReportModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == ReportServices.setReportDataName)
            .finalResult
            .responseData
            ?.data);
        print(apartmentModel);
        emit(ReportLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteReportData>((event, emit) async {
      emit(ReportLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ReportServices.deleteReportData(reportId: event.reportId),
            name: ReportServices.deleteReportDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ReportLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(ReportLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshReportPage>((event, emit) {
      emit(ReportLoading());
      emit(ReportLoaded(rebuildNUmber: 1));
    });
  }
}
