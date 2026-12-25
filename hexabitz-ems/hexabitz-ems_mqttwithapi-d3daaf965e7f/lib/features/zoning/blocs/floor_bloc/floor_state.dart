part of 'floor_bloc.dart';

abstract class FloorState {
  final int rebuildNUmber;
  const FloorState({this.rebuildNUmber = 0});
}

class FloorInitial extends FloorState {}

class FloorLoading extends FloorState {
  FloorLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class FloorLoaded extends FloorState {
  final FloorsModel? floorsModel;
  final BuildingsModel? buildingsModel;

  FloorLoaded({this.floorsModel, this.buildingsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class FloorLoadError extends FloorState {
  final BaseError error;

  FloorLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
