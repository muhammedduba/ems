import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/dashboard/models/admin_dashboard_model.dart';
import 'package:ems/features/dashboard/models/user_dashboard_model.dart';
import 'package:ems/features/dashboard/repositories/admin_dashboard_services.dart';

part 'dashboard_event.dart';

part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<FetchDashboardData>((event, emit) async {
      emit(DashboardLoading());

      //delete this line when using api

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: DashboardServices.getAdminDashboard(),
            name: DashboardServices.getAdminDashboardName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(DashboardLoadError(error: errorItem.finalResult.error!));
      } else {
        print(parallelServiceResult
            .firstWhere((element) =>
                element.name == DashboardServices.getAdminDashboardName)
            .finalResult
            .responseData
            ?.data);
        AdminDashboard adminDashboard = AdminDashboard.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == DashboardServices.getAdminDashboardName)
                .finalResult
                .responseData
                ?.data);
        emit(DashboardLoaded(adminDashboard: adminDashboard));
      }
      //await Future.delayed(const Duration(seconds: 2));
    });
  }
}

// emit(DashboardLoaded(
// adminDashboard: AdminDashboard(
// alertMessagesCount: 1,
// electricityConsumptionSum: 50,
// electricityDailyBenchmark: 10,
// electricityMeterCount: 4,
// gasConsumptionSum: 100,
// gasDailyBenchmark: 20,
// gasMetersCount: 7,
// waterConsumptionSum: 150,
// waterDailyBenchmark: 30,
// waterMeterCount: 10)));
