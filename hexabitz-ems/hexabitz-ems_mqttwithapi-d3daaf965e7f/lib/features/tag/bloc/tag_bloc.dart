import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/tag/models/tag_model.dart';
import 'package:ems/features/tag/models/tags_model.dart';
import 'package:ems/features/tag/repositories/tag_services/tag_services.dart';

part 'tag_event.dart';
part 'tag_state.dart';

class TagBloc extends Bloc<TagEvent, TagState> {
  TagBloc() : super(TagInitial()) {
    on<FetchTagData>((event, emit) async {
      emit(TagLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: TagServices.getAllTagsData(),
            name: TagServices.getAllTagsDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(TagLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        TagsModel tags = TagsModel.fromJson(parallelServiceResult
            .firstWhere(
                (element) => element.name == TagServices.getAllTagsDataName)
            .finalResult
            .responseData
            ?.data);
        emit(TagLoaded(tags: tags, rebuildNUmber: 0));
      }
    });

    on<SetTagData>((event, emit) async {
      emit(TagLoading(rebuildNUmber: 2));
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: TagServices.setTagData(tagModel: event.tagModel),
            name: TagServices.setTagDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(TagLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 2));
      } else {
        emit(TagLoaded(rebuildNUmber: 1));
      }
    });

    on<DeleteTagData>((event, emit) async {
      emit(TagLoading());
      ParallelService parallelService = ParallelService(services: [
        ParallelModel(
            service: TagServices.deleteTagData(tagId: event.tagModelId),
            name: TagServices.deleteTagDataName),
      ]);
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult
            .firstWhere((element) => element.finalResult.hasError);
        emit(TagLoadError(
            error: errorItem.finalResult.error!, rebuildNUmber: 0));
      } else {
        emit(TagLoaded(rebuildNUmber: 1));
      }
    });

    on<RefreshTagPage>((event, emit) {
      emit(TagLoading());
      emit(TagLoaded(rebuildNUmber: 1));
    });
  }
}
