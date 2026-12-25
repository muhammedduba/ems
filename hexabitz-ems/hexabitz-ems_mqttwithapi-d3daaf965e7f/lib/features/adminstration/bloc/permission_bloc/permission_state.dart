part of 'permission_bloc.dart';

abstract class PermissionState {
  final int rebuildNUmber;
  const PermissionState({this.rebuildNUmber = 0});
}

class PermissionInitial extends PermissionState {}

class PermissionLoading extends PermissionState {
  PermissionLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class PermissionLoaded extends PermissionState {
  final RolesModel? rolesModel;

  PermissionLoaded({this.rolesModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class PermissionLoadError extends PermissionState {
  final BaseError error;

  PermissionLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
