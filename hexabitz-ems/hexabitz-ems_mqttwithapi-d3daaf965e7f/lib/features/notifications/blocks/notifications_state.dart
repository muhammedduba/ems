part of 'notifications_bloc.dart';

abstract class NotificationsState {
  final int rebuildNUmber;
  const NotificationsState({this.rebuildNUmber = 0});
}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {
  NotificationsLoading({int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class NotificationsLoaded extends NotificationsState {
  final NotificationsModel? notificationsModel;

  NotificationsLoaded({this.notificationsModel, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}

class NotificationsLoadError extends NotificationsState {
  final BaseError error;

  NotificationsLoadError({required this.error, int rebuildNUmber = 0})
      : super(rebuildNUmber: rebuildNUmber);
}
