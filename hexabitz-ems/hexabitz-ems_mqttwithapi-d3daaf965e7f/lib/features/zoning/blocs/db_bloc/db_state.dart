part of 'db_bloc.dart';

abstract class DBState {
  final int rebuildNUmber;
  const DBState({this.rebuildNUmber = 0});
}

class DBInitial extends DBState {}

class DBLoading extends DBState {
  DBLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class DBLoaded extends DBState {
  final DBsModel? dbsModel;
  final SMDBsModel? smDBsModel;

  DBLoaded({this.dbsModel, this.smDBsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class DBLoadError extends DBState {
  final BaseError error;

  DBLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
