part of 'readings_bloc.dart';

abstract class ReadingsState {
  final int rebuildNUmber;
  const ReadingsState({this.rebuildNUmber = 0});
}

class ReadingInitial extends ReadingsState {}

class ReadingLoading extends ReadingsState {
  ReadingLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class ReadingLoaded extends ReadingsState {
  final ReadingsModel? readingsModel;
  final MetersModel? metersModel;

  ReadingLoaded({this.readingsModel, this.metersModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class ReadingLoadError extends ReadingsState {
  final BaseError error;

  ReadingLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
