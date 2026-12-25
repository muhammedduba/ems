part of 'interface_bloc.dart';

abstract class InterfaceState {
  final int rebuildNUmber;
  const InterfaceState({this.rebuildNUmber = 0});
}

class InterfaceInitial extends InterfaceState {}

class InterfaceLoading extends InterfaceState {
  InterfaceLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class InterfaceLoaded extends InterfaceState {
  final InterfacesModel? interfaces;
  final BuildingsModel? buildings;

  InterfaceLoaded({this.interfaces, this.buildings, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class InterfaceLoadError extends InterfaceState {
  final BaseError error;

  InterfaceLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
