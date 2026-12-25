part of 'building_bloc.dart';

abstract class BuildingEvent {
  const BuildingEvent();
}

class FetchBuildingsData extends BuildingEvent {
  FetchBuildingsData();
}

class SetBuildingData extends BuildingEvent {
  final BuildingModel? buildingModel;
  SetBuildingData({this.buildingModel});
}

class DeleteBuildingData extends BuildingEvent {
  final int? buildingId;
  DeleteBuildingData({this.buildingId});
}

class RefreshBuildingPage extends BuildingEvent {
  RefreshBuildingPage();
}
