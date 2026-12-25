part of 'dashboard_bloc.dart';

abstract class DashboardState {
  const DashboardState();
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final AdminDashboard? adminDashboard;
  final UserDashboard? userDashboard;
  DashboardLoaded({this.adminDashboard, this.userDashboard});
}

class DashboardLoadError extends DashboardState {
  final BaseError error;

  DashboardLoadError({required this.error});
}
