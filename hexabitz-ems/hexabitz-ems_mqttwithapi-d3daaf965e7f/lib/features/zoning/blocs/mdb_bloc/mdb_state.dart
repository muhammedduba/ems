part of 'mdb_bloc.dart';

abstract class MDBState {
  final int rebuildNUmber;
  const MDBState({this.rebuildNUmber = 0});
}

class MDBInitial extends MDBState {}

class MDBLoading extends MDBState {
  MDBLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class MDBLoaded extends MDBState {
  final MDBsModel? mDBsModel;
  final BuildingsModel? buildingsModel;

  MDBLoaded({this.mDBsModel, this.buildingsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class MDBLoadError extends MDBState {
  final BaseError error;

  MDBLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
