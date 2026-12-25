part of 'setting_bloc.dart';

abstract class SettingEvent {
  const SettingEvent();
}

class FetchSettingData extends SettingEvent {
  FetchSettingData();
}

class SetSettingData extends SettingEvent {
  final SettingModel? settingModel;
  SetSettingData({this.settingModel});
}
