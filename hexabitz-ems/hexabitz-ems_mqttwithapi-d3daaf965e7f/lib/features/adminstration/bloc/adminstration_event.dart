part of 'adminstration_bloc.dart';

abstract class AdminstrationEvent {
  const AdminstrationEvent();
}

class FetchAdminstrationUsersData extends AdminstrationEvent {
  FetchAdminstrationUsersData();
}

class FetchAdminstrationpermissionData extends AdminstrationEvent {
  FetchAdminstrationpermissionData();
}
