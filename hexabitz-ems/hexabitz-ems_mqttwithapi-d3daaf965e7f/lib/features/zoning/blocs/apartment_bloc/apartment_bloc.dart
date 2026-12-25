import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/apartment_model/apartment_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';
import 'package:ems/features/zoning/repositories/apartment_services/apartment_services.dart';
import 'package:ems/features/zoning/repositories/section_services/section_services.dart';

part 'apartment_event.dart';
part 'apartment_state.dart';

class ApartmentBloc extends Bloc<ApartmentEvent, ApartmentState> {
  ApartmentBloc() : super(ApartmentInitial()) {
    on<FetchApartmentsData>((event, emit) async {
      emit(ApartmentLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ApartmentServices.getCurrentUserApartmentData(),
            name: ApartmentServices.getCurrentUserApartmentDataName),
        ParallelModel(
            service: SectionServices.getCurrentUserSectionData(),
            name: SectionServices.getCurrentUserSectionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ApartmentLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        ApartmentsModel apartmentsModel = ApartmentsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    ApartmentServices.getCurrentUserApartmentDataName)
                .finalResult
                .responseData
                ?.data);
        SectionsModel sectionsModel = SectionsModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name ==
                    SectionServices.getCurrentUserSectionDataName)
                .finalResult
                .responseData
                ?.data);
        print(parallelServiceResult
            .firstWhere((element) =>
                element.name ==
                ApartmentServices.getCurrentUserApartmentDataName)
            .finalResult
            .responseData
            ?.data);
        emit(ApartmentLoaded(
            apartmentsModel: apartmentsModel,
            sectionsModel: sectionsModel,
            rebuildNUmber: 0));
      }
    });

    on<SetApartmentData>((event, emit) async {
      emit(ApartmentLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ApartmentServices.setApartmentData(
                apartmentModel: event.apartmentModel),
            name: ApartmentServices.setApartmentDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ApartmentLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        ApartmentModel apartmentModel = ApartmentModel.fromJson(
            parallelServiceResult
                .firstWhere((element) =>
                    element.name == ApartmentServices.setApartmentDataName)
                .finalResult
                .responseData
                ?.data);
        print(apartmentModel);
        emit(ApartmentLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteApartmentData>((event, emit) async {
      emit(ApartmentLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: ApartmentServices.deleteApartmentData(
                apartmentId: event.apartmentModelId),
            name: ApartmentServices.deleteApartmentDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(ApartmentLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(ApartmentLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshApartmentPage>((event, emit) {
      emit(ApartmentLoading());
      emit(ApartmentLoaded(rebuildNUmber: 1));
    });
  }
}
