part of 'permission_bloc.dart';

abstract class PermissionEvent {
  const PermissionEvent();
}

class FetchPermissionsData extends PermissionEvent {
  FetchPermissionsData();
}

class SetPermissionsData extends PermissionEvent {
  final RoleModel? roleModel;
  SetPermissionsData({this.roleModel});
}
