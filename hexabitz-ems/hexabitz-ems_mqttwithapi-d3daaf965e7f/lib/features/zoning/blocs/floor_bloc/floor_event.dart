part of 'floor_bloc.dart';

abstract class FloorEvent {
  const FloorEvent();
}

class FetchFloorsData extends FloorEvent {
  FetchFloorsData();
}

class SetFloorData extends FloorEvent {
  final FloorModel? floorModel;
  SetFloorData({this.floorModel});
}

class DeleteFloorData extends FloorEvent {
  final int? floorModelId;
  DeleteFloorData({this.floorModelId});
}

class RefreshFloorPage extends FloorEvent {
  RefreshFloorPage();
}
