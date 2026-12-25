part of 'db_bloc.dart';

abstract class DBEvent {
  const DBEvent();
}

class FetchDBData extends DBEvent {
  FetchDBData();
}

class SetDBData extends DBEvent {
  final DBModel? dbModel;
  SetDBData({this.dbModel});
}

class DeleteDBData extends DBEvent {
  final int? dbModelId;
  DeleteDBData({this.dbModelId});
}

class RefreshDBPage extends DBEvent {
  RefreshDBPage();
}
