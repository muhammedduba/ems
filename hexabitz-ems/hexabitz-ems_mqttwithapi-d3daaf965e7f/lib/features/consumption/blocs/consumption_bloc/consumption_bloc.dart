import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/consumption/models/consumption_data_model.dart';
import 'package:ems/features/consumption/models/consumption_model.dart';
import 'package:ems/features/consumption/repositories/consumption_services.dart';

part 'consumption_event.dart';
part 'consumption_state.dart';

class ConsumptionBloc extends Bloc<ConsumptionEvent, ConsumptionState> {
  ConsumptionBloc() : super(ConsumptionInitial()) {
    on<FetchConsumptionData>((event, emit) async {
      emit(ConsumptionLoading());

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ConsumptionServices.getConsumptionData(),
            name: ConsumptionServices.getConsumptionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ConsumptionLoadError(error: errorItem.finalResult.error!));
      } else {
        print(parallelServiceResult
            .firstWhere((element) =>
                element.name == ConsumptionServices.getConsumptionDataName)
            .finalResult
            .responseData
            ?.data);
        ConsumptionDataModel consumptionDataModel =
            ConsumptionDataModel.fromJson(parallelServiceResult
                .firstWhere((element) =>
                    element.name == ConsumptionServices.getConsumptionDataName)
                .finalResult
                .responseData
                ?.data);
        emit(ConsumptionLoaded(consumptionDataModel: consumptionDataModel));
      }
      //delete this line when using api
      // await Future.delayed(const Duration(seconds: 1));
    });

    on<FetchMeterConsumptionData>((event, emit) async {
      emit(ConsumptionLoading(rebuild: false));

      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ConsumptionServices.getMeterConsumptionData(
                meterConsumptionModel: event.meterConsumptionModel),
            name: ConsumptionServices.getMeterConsumptionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ConsumptionLoadError(
            error: errorItem.finalResult.error!, rebuild: false));
      } else {
        print(parallelServiceResult
            .firstWhere((element) =>
                element.name == ConsumptionServices.getMeterConsumptionDataName)
            .finalResult
            .responseData
            ?.data);
        ConsumptionModel meterConsumptionDataModel = ConsumptionModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ConsumptionServices.getMeterConsumptionDataName)
                .finalResult
                .responseData
                ?.data);
        emit(MeterConsumptionLoaded(
            meterConsumptionModel: meterConsumptionDataModel, rebuild: false));
      }
      //delete this line when using api
      // await Future.delayed(const Duration(seconds: 1));
    });
  }
}
