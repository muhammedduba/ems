part of 'common_location_bloc.dart';

abstract class CommonLocationEvent {
  const CommonLocationEvent();
}

class FetchCommonLocationData extends CommonLocationEvent {
  FetchCommonLocationData();
}

class SetCommonLocationData extends CommonLocationEvent {
  final CommonLocationModel? commonLocationModel;
  SetCommonLocationData({this.commonLocationModel});
}

class DeleteCommonLocationData extends CommonLocationEvent {
  final int? commonLocationModelId;
  DeleteCommonLocationData({this.commonLocationModelId});
}

class RefreshCommonLocationPage extends CommonLocationEvent {
  RefreshCommonLocationPage();
}
