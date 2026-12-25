part of 'smdb_bloc.dart';

abstract class SMDBEvent {
  const SMDBEvent();
}

class FetchSMDBData extends SMDBEvent {
  FetchSMDBData();
}

class SetSmDBData extends SMDBEvent {
  final SMDBModel? smDBModel;
  SetSmDBData({this.smDBModel});
}

class DeleteSmDBData extends SMDBEvent {
  final int? smDBModelId;
  DeleteSmDBData({this.smDBModelId});
}

class RefreshSMDBPage extends SMDBEvent {
  RefreshSMDBPage();
}
