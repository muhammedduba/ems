import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/parameter/models/parameter_unit_model.dart';
import 'package:ems/features/parameter/repositories/parameter_unit_services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'parameter_unit_event.dart';
part 'parameter_unit_state.dart';

class ParameterUnitBloc extends Bloc<ParameterUnitEvent, ParameterUnitState> {
  ParameterUnitBloc() : super(ParameterUnitInitial()) {
    on<FetchParameterUnitData>((event, emit) async {
      emit(ParameterUnitLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterUnitServices.getParameterUnitsData(),
            name: ParameterUnitServices.getParameterUnitsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterUnitLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        ParameterUnitsModel parameterUnitsModel = ParameterUnitsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ParameterUnitServices.getParameterUnitsDataName)
                .finalResult
                .responseData
                ?.data);
        emit(ParameterUnitLoaded(
            parameterUnitsModel: parameterUnitsModel, rebuildNUmber: 0));
      }
    });

    on<SetParameterUnit>((event, emit) async {
      emit(ParameterUnitLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ParameterUnitServices.setParameterUnit(
                parameterUnitModel: event.parameterUnitModel),
            name: ParameterUnitServices.setParameterUnitName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ParameterUnitLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(ParameterUnitLoaded(rebuildNUmber: 1));
      }
    });
  }
}
