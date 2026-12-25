import 'package:bloc/bloc.dart';
import 'package:ems/core/services/api/error_types.dart';
import 'package:ems/core/services/parallel/parallel_model.dart';
import 'package:ems/core/services/parallel/parallel_service.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:ems/features/notifications/repositories/notification_services.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc() : super(NotificationsInitial()) {
    on<FetchNotificationsData>((event, emit) async {
      emit(NotificationsLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: NotificationServices.getCurrentUserNotificationsData(
              getAll: event.getAll,
            ),
            name: NotificationServices.getCurrentUserNotificationsDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          NotificationsLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        NotificationsModel notificationsModel = NotificationsModel.fromJson(
          parallelServiceResult
              .firstWhere(
                (element) =>
                    element.name ==
                    NotificationServices.getCurrentUserNotificationsDataName,
              )
              .finalResult
              .responseData
              ?.data,
        );
        emit(
          NotificationsLoaded(
            notificationsModel: notificationsModel,
            rebuildNUmber: 0,
          ),
        );
      }
    });

    on<SetNotificationAsReadData>((event, emit) async {
      //emit(NotificationsLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: NotificationServices.setNotificationASReadData(
              notificationId: event.alertId,
            ),
            name: NotificationServices.setNotificationASReadDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          NotificationsLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      }
      // else {
      //   emit(NotificationsLoaded(rebuildNUmber: 0));
      // }
    });

    on<DeleteNotificationData>((event, emit) async {
      emit(NotificationsLoading());
      ParallelService parallelService = ParallelService(
        services: [
          ParallelModel(
            service: NotificationServices.deleteNotificationData(
              notificationId: event.alertId,
            ),
            name: NotificationServices.deleteNotificationDataName,
          ),
        ],
      );
      var parallelServiceResult = await parallelService.getResults();
      if (parallelService.isServicesFailed()) {
        var errorItem = parallelServiceResult.firstWhere(
          (element) => element.finalResult.hasError,
        );
        emit(
          NotificationsLoadError(
            error: errorItem.finalResult.error!,
            rebuildNUmber: 0,
          ),
        );
      } else {
        emit(NotificationsLoaded(rebuildNUmber: 1));
      }
    });
  }
}
