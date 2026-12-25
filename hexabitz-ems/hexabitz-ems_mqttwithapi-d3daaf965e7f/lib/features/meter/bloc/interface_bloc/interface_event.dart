part of 'interface_bloc.dart';

abstract class InterfaceEvent {
  const InterfaceEvent();
}

class FetchInterfaceData extends InterfaceEvent {
  FetchInterfaceData();
}

class FetchInterfaceTypeData extends InterfaceEvent {
  FetchInterfaceTypeData();
}

class SetInterfaceData extends InterfaceEvent {
  final InterfaceModel? interfaceModel;
  SetInterfaceData({this.interfaceModel});
}

class DeleteInterfaceData extends InterfaceEvent {
  final int? interfaceId;
  DeleteInterfaceData({this.interfaceId});
}

class ResetInterfaceData extends InterfaceEvent {
  final int? interfaceId;
  ResetInterfaceData({this.interfaceId});
}

class RefreshInterfacePage extends InterfaceEvent {
  RefreshInterfacePage();
}
