part of 'mdb_bloc.dart';

abstract class MDBEvent {
  const MDBEvent();
}

class FetchMDBData extends MDBEvent {
  FetchMDBData();
}

class SetMDBData extends MDBEvent {
  final MDBModel? mDBModel;
  SetMDBData({this.mDBModel});
}

class DeleteMDBData extends MDBEvent {
  final int? mDBModelId;
  DeleteMDBData({this.mDBModelId});
}

class RefreshMDBPage extends MDBEvent {
  final int? mDBModelId;
  RefreshMDBPage({this.mDBModelId});
}
