part of 'section_bloc.dart';

abstract class SectionState {
  final int rebuildNUmber;
  const SectionState({this.rebuildNUmber = 0});
}

class SectionInitial extends SectionState {}

class SectionLoading extends SectionState {
  SectionLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class SectionLoaded extends SectionState {
  final SectionsModel? sectionsModel;
  final FloorsModel? floorsModel;

  SectionLoaded({this.sectionsModel, this.floorsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class SectionLoadError extends SectionState {
  final BaseError error;

  SectionLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
