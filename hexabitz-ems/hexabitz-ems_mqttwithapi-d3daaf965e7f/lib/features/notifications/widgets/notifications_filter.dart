import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_buttons.dart';
import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_drop_down.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/notifications/models/notification_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/strings_manager/strings_manager.dart';

class NotificationsFilter extends StatefulWidget {
  const NotificationsFilter({
    required this.allNotifications,
    required this.filterAndUpdate,
  });
  final List<NotificationModel> allNotifications;
  final Function filterAndUpdate;
  @override
  State<NotificationsFilter> createState() => _NotificationsFilterState();
}

class _NotificationsFilterState extends State<NotificationsFilter> {
  Map<int, String> notificationTypes = {
    0: StringsManager.overload.tr(),
    1: StringsManager.communication.tr(),
    2: StringsManager.all.tr(),
  };
  Map<int, String> notificationStates = {
    0: StringsManager.read.tr(),
    1: StringsManager.unread.tr(),
    2: StringsManager.all.tr(),
  };

  String notificationTypeName = '';
  String notificationStateName = '';

  bool enableEndDateTime = false;
  bool enableDateGroup = false;
  DateTime startDateTime = DateTime.now();
  DateTime endDateTime = DateTime.now();
  StreamController<int> stream = StreamController.broadcast();

  TextEditingController endDateTimeTextEditingController =
      TextEditingController();
  TextEditingController startDateTimeTextEditingController =
      TextEditingController();

  void onchangeNotificationTypeDropdown(String val) {
    notificationTypeName = val;
  }

  void onchangeNotificationStateDropdown(String val) {
    notificationStateName = val;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: SizedBox(
        height: Responsive.isMobile(context) ? 220 : 150,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: EmsColors.surfaceSunk,
            border: Border.all(color: EmsColors.line),
            borderRadius: BorderRadius.circular(EmsRadius.md),
          ),
          child: Flex(
            direction: Responsive.isMobile(context)
                ? Axis.vertical
                : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 20,
                child: Flex(
                  direction: Axis.horizontal,
                  children: [
                    Flexible(
                      flex: 10,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 10.0.h),
                        child: Flex(
                          direction: Axis.vertical,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Flexible(
                              flex: 1,
                              child: SimpleDropDown(
                                stream: stream,
                                onSelected: onchangeNotificationTypeDropdown,
                                enable: true,
                                defaultText: StringsManager
                                    .select_type_with_three_dots
                                    .tr(),
                                label: StringsManager.notification_type.tr(),
                                items: notificationTypes.values.toList(),
                              ),
                            ),
                            Flexible(
                              flex: 1,
                              child: SimpleDropDown(
                                stream: stream,
                                onSelected: onchangeNotificationStateDropdown,
                                enable: true,
                                defaultText: StringsManager
                                    .select_state_with_three_dots
                                    .tr(),
                                label: StringsManager.notification_state.tr(),
                                items: notificationStates.values.toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (!Responsive.isMobile(context))
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.0.h),
                  child: const VerticalDivider(color: EmsColors.line),
                ),
              Flexible(
                flex: Responsive.isMobile(context)
                    ? 10
                    : Responsive.isTablet(context)
                    ? 4
                    : 2,
                child: Padding(
                  padding: EdgeInsets.only(
                    right: 5.0.h,
                    top: 15.0.h,
                    bottom: 15.0.h,
                  ),
                  child: Flex(
                    direction: Responsive.isMobile(context)
                        ? Axis.horizontal
                        : Axis.vertical,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 10, right: 3),
                          width: double.infinity,
                          child: ElevatedButton(
                            style: EmsButtons.solid(EmsColors.brandDeep),
                            onPressed: () {
                              if ((notificationStateName.isNotEmpty) &&
                                  (notificationTypeName.isNotEmpty)) {
                                var notificationStateId = notificationStates
                                    .keys
                                    .firstWhere(
                                      (element) =>
                                          notificationStates[element] ==
                                          notificationStateName,
                                    );
                                var notificationTypeId = notificationTypes.keys
                                    .firstWhere(
                                      (element) =>
                                          notificationTypes[element] ==
                                          notificationTypeName,
                                    );
                                List<NotificationModel> newSource = [];
                                for (
                                  var i = 0;
                                  i < widget.allNotifications.length;
                                  i++
                                ) {
                                  if (((widget.allNotifications[i].isRead ==
                                                  true &&
                                              notificationStateId == 0) ||
                                          (widget.allNotifications[i].isRead ==
                                                  false &&
                                              notificationStateId == 1) ||
                                          (notificationStateId == 2)) &&
                                      ((widget.allNotifications[i].alertType ==
                                              notificationTypeId) ||
                                          (notificationTypeId == 2))) {
                                    newSource.add(widget.allNotifications[i]);
                                  }
                                }
                                widget.filterAndUpdate(newSource);
                              } else {
                                ScaffoldMessenger.of(
                                  context,
                                ).removeCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(5),
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 2000),
                                    content: Text(
                                      StringsManager
                                          .please_enter_all_required_information
                                          .tr(),
                                    ),
                                  ),
                                );
                              }
                            },
                            child: AutoSizeText(
                              StringsManager.view_notifications.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h, width: 5),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(left: 10, right: 3),
                          width: double.infinity,
                          child: ElevatedButton(
                            style: EmsButtons.soft(EmsColors.danger),
                            onPressed: () {
                              notificationStateName = '';
                              notificationTypeName = '';
                              widget.filterAndUpdate(widget.allNotifications);
                              stream.add(1);
                            },
                            child: AutoSizeText(
                              StringsManager.reset.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
