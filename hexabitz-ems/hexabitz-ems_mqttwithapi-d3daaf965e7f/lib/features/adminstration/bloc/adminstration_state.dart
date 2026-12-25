part of 'adminstration_bloc.dart';

abstract class AdminstrationState {
  const AdminstrationState();
}

class AdminstrationInitial extends AdminstrationState {}

class AdminstrationLoading extends AdminstrationState {}

class AdminstrationUsersLoaded extends AdminstrationState {
  final String? token;

  AdminstrationUsersLoaded({this.token});
}

class AdminstrationpermissionLoaded extends AdminstrationState {
  final String? token;

  AdminstrationpermissionLoaded({this.token});
}

class AdminstrationLoadError extends AdminstrationState {
  final BaseError error;

  AdminstrationLoadError({required this.error});
}
