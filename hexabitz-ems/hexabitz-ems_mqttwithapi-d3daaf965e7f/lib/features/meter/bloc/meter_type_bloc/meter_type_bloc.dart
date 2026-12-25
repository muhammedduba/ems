import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/meter_type_model.dart';
import 'package:ems/features/meter/repositories/meter_type_services.dart';

part 'meter_type_event.dart';
part 'meter_type_state.dart';

class MeterTypeBloc extends Bloc<MeterTypeEvent, MeterTypeState> {
  MeterTypeBloc() : super(MeterTypeInitial()) {
    on<FetchMeterTypeData>((event, emit) async {
      emit(MeterTypeLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MeterTypeServices.getMeterTypeData(),
            name: MeterTypeServices.getMeterTypeDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MeterTypeLoadError(error: errorItem.finalResult.error!));
      } else {
        MeterTypesModel meterTypesModel = MeterTypesModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == MeterTypeServices.getMeterTypeDataName)
                .finalResult
                .responseData
                ?.data);
        emit(MeterTypeLoaded(meterTypes: meterTypesModel, rebuildNUmber: 0));
      }
    });

    on<SetMeterTypeData>((event, emit) async {
      emit(MeterTypeLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: MeterTypeServices.setMeterTypeData(
                meterTypeModel: event.meterTypeModel),
            name: MeterTypeServices.setMeterTypesDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(MeterTypeLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(MeterTypeLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshMeterTypePage>((event, emit) {
      emit(MeterTypeLoading());
      emit(MeterTypeLoaded(rebuildNUmber: 1));
    });
  }
}
