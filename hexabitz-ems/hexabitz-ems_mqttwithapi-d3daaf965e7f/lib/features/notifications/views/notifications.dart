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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/strings_manager/strings_manager.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.notifications.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
      bottomSheet: const CreditFooter(),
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
                  BlocProvider.of<NotificationsBloc>(context)
                      .add(FetchNotificationsData());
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
                    BlocProvider.of<NotificationsBloc>(context)
                        .add(FetchNotificationsData());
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
    BlocProvider.of<NotificationsBloc>(context)
        .add(SetNotificationAsReadData(alertId: id));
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
      padding:
          EdgeInsets.only(bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
      child: SizedBox(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4), topRight: Radius.circular(4)),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 3.0.h),
            child: SizedBox(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Colors.black12),
                      left: BorderSide(color: Colors.black12),
                      right: BorderSide(color: Colors.black12),
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 5.w),
                      child:  Text(
                        StringsManager.meter.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w700,
                            fontSize: 20.0),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                      child: const Divider(color: Colors.black26),
                    ),
                    NotificationsFilter(
                      allNotifications: widget.notificationsModel.result!,
                      filterAndUpdate: filterData,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.0.w, vertical: 5.0.h),
                        child: SizedBox(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: const BorderRadius.all(
                                Radius.circular(5),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              child: ListView.builder(
                                itemCount: notifications.length,
                                itemBuilder: (ctx, index) {
                                  return NotificationTile(
                                      notification: notifications[index],markAsRead: markAsRead);
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
