part of 'dashboard_bloc.dart';

abstract class DashboardEvent {
  const DashboardEvent();
}

class FetchDashboardData extends DashboardEvent {
  FetchDashboardData();
}
