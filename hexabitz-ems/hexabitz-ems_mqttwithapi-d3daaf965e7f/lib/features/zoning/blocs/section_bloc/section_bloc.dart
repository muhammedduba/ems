import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/zoning/models/floor_model/floor_model.dart';
import 'package:ems/features/zoning/models/section_model/section_model.dart';

import 'package:ems/features/zoning/repositories/floor_sevices/floor_sevices.dart';
import 'package:ems/features/zoning/repositories/section_services/section_services.dart';

part 'section_event.dart';
part 'section_state.dart';

class SectionBloc extends Bloc<SectionEvent, SectionState> {
  SectionBloc() : super(SectionInitial()) {
    on<FetchSectionsData>((event, emit) async {
      emit(SectionLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: FloorServices.getCurrentUserFloorsData(),
            name: FloorServices.getCurrentUserFloorsDataName),
        ParallelModel(
            service: SectionServices.getCurrentUserSectionData(),
            name: SectionServices.getCurrentUserSectionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SectionLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        FloorsModel floorsModel = FloorsModel.fromJson(parallelServiceResult
            .firstWhere((element) =>
                element.name == FloorServices.getCurrentUserFloorsDataName)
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
        emit(SectionLoaded(
            floorsModel: floorsModel,
            sectionsModel: sectionsModel,
            rebuildNUmber: 0));
      }
    });

    on<SetSectionData>((event, emit) async {
      emit(SectionLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: SectionServices.setASectionData(
                sectionModel: event.sectionModel),
            name: SectionServices.setSectionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SectionLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(SectionLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteSectionData>((event, emit) async {
      emit(SectionLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: SectionServices.deleteSectionData(
                sectionId: event.sectionModelId),
            name: SectionServices.deleteSectionDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(SectionLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(SectionLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshSectionPage>((event, emit) {
      emit(SectionLoading());
      emit(SectionLoaded(rebuildNUmber: 1));
    });
  }
}
