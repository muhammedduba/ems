part of 'smdb_bloc.dart';

abstract class SMDBState {
  final int rebuildNUmber;
  const SMDBState({this.rebuildNUmber = 0});
}

class SMDBInitial extends SMDBState {}

class SMDBLoading extends SMDBState {
  SMDBLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class SMDBLoaded extends SMDBState {
  final SMDBsModel? smDBsModel;
  final MDBsModel? mDBsModel;

  SMDBLoaded({this.smDBsModel, this.mDBsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class SMDBLoadError extends SMDBState {
  final BaseError error;

  SMDBLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
