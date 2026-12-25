import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/notifications/blocks/notifications_bloc.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:ems/features/notifications/widgets/notification_tile.dart';
import 'package:ems/features/notifications/widgets/notifications_filter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/strings_manager/strings_manager.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return EmsScaffold(
      title: StringsManager.notifications.tr(),
      body: BlocProvider(
        create: (context) => NotificationsBloc()..add(FetchNotificationsData()),
        child: Builder(
          builder: (context) => BlocBuilder(
            bloc: BlocProvider.of<NotificationsBloc>(context),
            builder: (context, state) {
              if (state is NotificationsLoading) {
                return const LoadingScreen();
              } else if (state is NotificationsLoaded) {
                if (state.rebuildNUmber == 1) {
                  BlocProvider.of<NotificationsBloc>(
                    context,
                  ).add(FetchNotificationsData());
                  return const SizedBox();
                }
                return NotificationsView(
                  notificationsModel: state.notificationsModel!,
                );
              } else if (state is NotificationsLoadError) {
                return SimpleErrorWidget(
                  type: state.error.errorType,
                  body: state.error.msg,
                  canClose: false,
                  tryAgainFunction: () {
                    BlocProvider.of<NotificationsBloc>(
                      context,
                    ).add(FetchNotificationsData());
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}

class NotificationsView extends StatefulWidget {
  const NotificationsView({Key? key, required this.notificationsModel})
    : super(key: key);
  final NotificationsModel notificationsModel;
  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  late List<NotificationModel> notifications;

  void filterData(List<NotificationModel> filterdNotifications) {
    setState(() {
      notifications = filterdNotifications;
    });
  }

  void markAsRead(int id) {
    BlocProvider.of<NotificationsBloc>(
      context,
    ).add(SetNotificationAsReadData(alertId: id));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    notifications = widget.notificationsModel.result!;
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: EmsPanel(
        title: StringsManager.meter.tr(),
        icon: Icons.notifications_none_rounded,
        expandChild: true,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NotificationsFilter(
              allNotifications: widget.notificationsModel.result!,
              filterAndUpdate: filterData,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: AnimatedSwitcher(
                duration: EmsMotion.base,
                switchInCurve: EmsMotion.settle,
                child: ListView.builder(
                  // A new key per filter result lets the list fade through.
                  key: ValueKey(Object.hashAll(notifications.map((e) => e.id))),
                  padding: const EdgeInsets.only(bottom: 8),
                  itemCount: notifications.length,
                  itemBuilder: (ctx, index) {
                    return EmsEntrance(
                      index: index < 12 ? index : 12,
                      child: NotificationTile(
                        notification: notifications[index],
                        markAsRead: markAsRead,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
