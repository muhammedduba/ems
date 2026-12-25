import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/meter/models/meter_model.dart';
import 'package:ems/features/meter/models/reading_model.dart';
import 'package:ems/features/meter/repositories/meter_services.dart';
import 'package:ems/features/meter/repositories/readings_services.dart';

part 'readings_event.dart';
part 'readings_state.dart';

class ReadingBloc extends Bloc<ReadingEvent, ReadingsState> {
  ReadingBloc() : super(ReadingInitial()) {
    on<FetchReadingData>((event, emit) async {
      emit(ReadingLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ReadingsServices.getReadingsData(0),
            name: ReadingsServices.getReadingsDataName),
        ParallelModel(
            service: MeterServices.getMeterData(),
            name: MeterServices.getMeterDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ReadingLoadError(error: errorItem.finalResult.error!));
      } else {
        ReadingsModel readingsModel = ReadingsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == ReadingsServices.getReadingsDataName)
                .finalResult
                .responseData
                ?.data);

        MetersModel metersModel = MetersModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == MeterServices.getMeterDataName)
            .finalResult
            .responseData
            ?.data);
        emit(ReadingLoaded(
            readingsModel: readingsModel,
            metersModel: metersModel,
            rebuildNUmber: 0));
      }
    });
    on<RefreshReadingData>((event, emit) async {
      emit(ReadingLoading());

      emit(ReadingLoaded(rebuildNUmber: 1));
    });
  }
}
