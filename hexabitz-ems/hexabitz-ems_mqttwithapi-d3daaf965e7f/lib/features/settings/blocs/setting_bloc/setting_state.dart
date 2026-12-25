part of 'setting_bloc.dart';

abstract class SettingState {
  final int rebuildNUmber;
  const SettingState({this.rebuildNUmber = 0});
}

class SettingInitial extends SettingState {}

class SettingLoading extends SettingState {
  SettingLoading({int rebuildNUmber = 0}) : super(rebuildNUmber: rebuildNUmber);
}

class SettingLoaded extends SettingState {
  final SettingsModel? settingsModel;

  SettingLoaded({this.settingsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class SettingLoadError extends SettingState {
  final BaseError error;

  SettingLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
