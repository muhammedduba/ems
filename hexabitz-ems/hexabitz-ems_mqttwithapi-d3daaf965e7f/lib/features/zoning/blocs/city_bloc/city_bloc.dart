import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/city_model/city_model.dart';
import 'package:ems/features/zoning/repositories/city_services/city_services.dart';

part 'city_event.dart';
part 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  CityBloc() : super(CityInitial()) {
    on<FetchCityData>((event, emit) async {
      emit(CityLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CityServices.getAllCitiesData(),
            name: CityServices.getAllCitiesDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CityLoadError(error: errorItem.finalResult.error!));
      } else {
        List<dynamic> cityMetaData = parallelServiceResult
            .firstWhere(
                (element) => element.name == CityServices.getAllCitiesDataName)
            .finalResult
            .responseData
            ?.data['result'];
        List<CityModel> cityData = cityMetaData
            .map(
              (e) => CityModel.fromJson(e),
            )
            .toList();
        emit(CityLoaded(cityData: cityData));
      }
    });

    on<SetCityData>((event, emit) async {
      emit(CityLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CityServices.setCityData(cityModel: event.cityModel),
            name: CityServices.setCityDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CityLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(CityLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteCityData>((event, emit) async {
      emit(CityLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: CityServices.deleteCityData(cityId: event.cityModelId),
            name: CityServices.deleteCityDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(CityLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(CityLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshCityPage>((event, emit) {
      emit(CityLoaded(rebuildNUmber: 1));
    });
  }
}
