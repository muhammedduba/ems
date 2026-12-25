part of 'notifications_bloc.dart';

abstract class NotificationsEvent {
  const NotificationsEvent();
}

class FetchNotificationsData extends NotificationsEvent {
  final bool? getAll;
  FetchNotificationsData({this.getAll = true});
}

class SetNotificationAsReadData extends NotificationsEvent {
  final int? alertId;
  SetNotificationAsReadData({this.alertId});
}

class DeleteNotificationData extends NotificationsEvent {
  final int? alertId;
  DeleteNotificationData({this.alertId});
}
